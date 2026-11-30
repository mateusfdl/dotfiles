#!/bin/bash

set -euo pipefail

readonly ACCOUNT_NAME="matheus"
readonly MACHINE_NAME="matheus"
readonly FLAKE_HOST="macbook"
readonly GITHUB_REPO="mateusfdl/dotfiles"
readonly DOTFILES_DIR="$HOME/codes/dotfiles"
readonly CHEZMOI_DIR="$HOME/.local/share/chezmoi"
readonly STATE_DIR="$HOME/.local/state/dotfiles-setup"
readonly SSH_KEY="$HOME/.ssh/id_ed25519"
readonly NIX_BIN="/nix/var/nix/profiles/default/bin/nix"
readonly NIX_PROFILE="/nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh"
readonly BREW_BIN="/opt/homebrew/bin/brew"
readonly CURRENT_SYSTEM="/run/current-system"
readonly SYNTHETIC_CONF="/etc/synthetic.conf"
readonly NIX=("$NIX_BIN" --extra-experimental-features "nix-command flakes")

log() {
  printf '==> %s\n' "$*"
}

skip() {
  printf '  - %s: already done\n' "$*"
}

fail() {
  printf 'error: %s\n' "$*" >&2
  exit 1
}

run_gh() {
  "${NIX[@]}" run nixpkgs#gh -- "$@"
}

run_chezmoi() {
  "${NIX[@]}" run nixpkgs#chezmoi -- "$@"
}

wait_for_enter() {
  read -r -p "$1 Then press Enter. " || fail "no input"
}

is_done() {
  [[ -f "$STATE_DIR/$1" ]]
}

mark_done() {
  mkdir -p "$STATE_DIR"
  touch "$STATE_DIR/$1"
}

system_is_active() {
  [[ -L "$CURRENT_SYSTEM" ]]
}

check_machine() {
  [[ "$(uname -s)" == "Darwin" && "$(uname -m)" == "arm64" ]] || fail "this script supports only Apple Silicon Macs"
  [[ "$(whoami)" == "$ACCOUNT_NAME" ]] || fail "the macOS account must be $ACCOUNT_NAME"
}

set_machine_names() {
  if system_is_active; then
    skip "machine names"
    return
  fi

  local name
  for name in ComputerName HostName LocalHostName; do
    if [[ "$(scutil --get "$name" 2>/dev/null || true)" == "$MACHINE_NAME" ]]; then
      skip "$name"
    else
      log "Set $name"
      sudo scutil --set "$name" "$MACHINE_NAME"
    fi
  done
}

open_app_store() {
  if system_is_active || is_done app-store; then
    skip "App Store"
    return
  fi

  log "Open the App Store"
  open -a "App Store"
  wait_for_enter "Sign in to the App Store."
  mark_done app-store
}

install_command_line_tools() {
  if xcode-select -p >/dev/null 2>&1; then
    skip "Command Line Tools"
    return
  fi

  log "Install the Command Line Tools"
  xcode-select --install || true
  until xcode-select -p >/dev/null 2>&1; do
    sleep 5
  done
}

install_nix() {
  if [[ -x "$NIX_BIN" ]]; then
    skip "Nix"
  else
    log "Install Determinate Nix"
    curl --proto '=https' --tlsv1.2 -sSf -L https://install.determinate.systems/nix | sh -s -- install
  fi

  set +u
  . "$NIX_PROFILE"
  set -u
}

create_ssh_key() {
  if [[ -f "$SSH_KEY" ]]; then
    skip "SSH key"
  else
    local email=""
    until [[ "$email" == ?*@?*.?* ]]; do
      read -r -p "Email for the SSH key: " email || fail "no email"
    done

    log "Create the SSH key"
    mkdir -p "$HOME/.ssh"
    chmod 700 "$HOME/.ssh"
    ssh-keygen -t ed25519 -C "$email" -f "$SSH_KEY"
  fi

  if [[ ! -s "$SSH_KEY.pub" ]]; then
    log "Create the public key from the private key"
    local public_key
    public_key="$(ssh-keygen -y -f "$SSH_KEY")"
    printf '%s\n' "$public_key" >"$SSH_KEY.pub"
  fi
}

github_login_is_ready() {
  local status
  status="$(run_gh auth status --active --hostname github.com 2>&1)" || return 1
  [[ "$status" == *"admin:public_key"* && "$status" == *"admin:ssh_signing_key"* ]]
}

login_to_github() {
  if github_login_is_ready; then
    skip "GitHub login"
    return
  fi

  log "Log in to GitHub"
  run_gh auth login --hostname github.com --web --git-protocol ssh --skip-ssh-key \
    --scopes admin:public_key,admin:ssh_signing_key
}

upload_ssh_key() {
  local key_type="$1"
  local endpoint="$2"
  local algorithm key registered_keys

  read -r algorithm key _ <"$SSH_KEY.pub"
  registered_keys="$(run_gh api --paginate "$endpoint" --jq '.[].key')"

  if [[ "$registered_keys" == *"$algorithm $key"* ]]; then
    skip "GitHub $key_type key"
    return
  fi

  log "Upload the GitHub $key_type key"
  run_gh ssh-key add "$SSH_KEY.pub" --type "$key_type" --title "$MACHINE_NAME"
}

check_github_ssh() {
  local response
  response="$(ssh -T git@github.com 2>&1 || true)"
  [[ "$response" == *"successfully authenticated"* ]] || fail "GitHub SSH failed: $response"
}

clone_dotfiles() {
  if [[ ! -e "$DOTFILES_DIR/.git" ]]; then
    log "Clone the dotfiles"
    mkdir -p "$(dirname "$DOTFILES_DIR")"
    git clone "git@github.com:$GITHUB_REPO" "$DOTFILES_DIR"
    return
  fi

  local origin
  origin="$(git -C "$DOTFILES_DIR" remote get-url origin)" || fail "$DOTFILES_DIR has no origin"
  origin="${origin%.git}"
  [[ "$origin" == *[:/]"$GITHUB_REPO" ]] || fail "$DOTFILES_DIR is a clone of $origin"
  git -C "$DOTFILES_DIR" rev-parse --verify --quiet HEAD >/dev/null ||
    fail "the clone in $DOTFILES_DIR is not complete: move it away and run this script again"
  skip "dotfiles clone"
}

link_chezmoi_source() {
  if [[ "$CHEZMOI_DIR" -ef "$DOTFILES_DIR" ]]; then
    skip "chezmoi source link"
    return
  fi

  [[ ! -e "$CHEZMOI_DIR" && ! -L "$CHEZMOI_DIR" ]] ||
    fail "$CHEZMOI_DIR is not a link to $DOTFILES_DIR: move it away and run this script again"

  log "Link the chezmoi source"
  mkdir -p "$(dirname "$CHEZMOI_DIR")"
  ln -s "$DOTFILES_DIR" "$CHEZMOI_DIR"
}

dotfiles_are_applied() {
  local externals external

  run_chezmoi verify --source "$DOTFILES_DIR" --exclude=externals >/dev/null 2>&1 || return 1
  externals="$(run_chezmoi managed --source "$DOTFILES_DIR" --include=externals --path-style=absolute)" || return 1

  while IFS= read -r external; do
    [[ -z "$external" || -e "$external/.git" ]] || return 1
  done <<<"$externals"
}

apply_dotfiles() {
  if is_done dotfiles; then
    skip "dotfiles"
    return
  fi

  if dotfiles_are_applied; then
    skip "dotfiles"
  else
    log "Apply the dotfiles"
    run_chezmoi init --source "$DOTFILES_DIR" --apply
  fi
  mark_done dotfiles
}

request_full_disk_access() {
  if system_is_active || is_done full-disk-access; then
    skip "Full Disk Access"
    return
  fi

  log "Open the Full Disk Access settings"
  open "x-apple.systempreferences:com.apple.preference.security?Privacy_AllFiles"
  wait_for_enter "Give Full Disk Access to this terminal."
  mark_done full-disk-access
}

install_homebrew() {
  if [[ -x "$BREW_BIN" ]]; then
    skip "Homebrew"
    return
  fi

  log "Install Homebrew"
  local installer
  installer="$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  /bin/bash -c "$installer"
}

back_up_shell_files() {
  local file backup
  for file in /etc/bashrc /etc/zshrc; do
    backup="$file.before-nix-darwin"
    [[ -f "$file" && ! -L "$file" ]] || continue
    [[ ! -e "$backup" && ! -L "$backup" ]] || fail "$backup already exists: check it and $file"

    log "Move $file to $backup"
    sudo mv "$file" "$backup"
  done
}

create_synthetic_conf() {
  if [[ -e "$SYNTHETIC_CONF" ]]; then
    skip "$SYNTHETIC_CONF"
    return
  fi

  log "Create $SYNTHETIC_CONF"
  printf 'nix\n' | sudo tee "$SYNTHETIC_CONF" >/dev/null
}

activate_system() {
  if system_is_active; then
    skip "nix-darwin"
    return
  fi

  back_up_shell_files
  create_synthetic_conf

  log "Activate nix-darwin"
  sudo -H "${NIX[@]}" run --inputs-from "$DOTFILES_DIR/nix" nix-darwin#darwin-rebuild -- \
    switch --flake "$DOTFILES_DIR/nix#$FLAKE_HOST"
}

main() {
  check_machine
  set_machine_names
  open_app_store
  install_command_line_tools
  install_nix
  create_ssh_key
  login_to_github
  upload_ssh_key authentication user/keys
  upload_ssh_key signing user/ssh_signing_keys
  check_github_ssh
  clone_dotfiles
  link_chezmoi_source
  apply_dotfiles
  request_full_disk_access
  install_homebrew
  activate_system
  log "Setup complete"
}

main "$@"
