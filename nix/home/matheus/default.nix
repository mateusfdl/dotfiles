{ ... }:
{
  imports = [
    ./bat.nix
    ./btop.nix
    ./chezmoi.nix
    ./cli.nix
    ./cmakelint.nix
    ./direnv.nix
    ./dust.nix
    ./entr.nix
    ./flyctl.nix
    ./gh.nix
    ./git.nix
    ./graphviz.nix
    ./hunk.nix
    ./hyperfine.nix
    ./jq.nix
    ./kata.nix
    ./lazydocker.nix
    ./lazygit.nix
    ./luarocks.nix
    ./mise.nix
    ./neovim.nix
    ./opencode.nix
    ./pandoc.nix
    ./python.nix
    ./railway.nix
    ./ruby.nix
    ./sd.nix
    ./sqlite.nix
    ./tectonic.nix
    ./tmuxinator.nix
    ./tokei.nix
    ./tree-sitter.nix
    ./uv.nix
    ./vikunja-cli.nix
    ./yq.nix
    ./z.nix
    ./zola.nix
  ];

  home.enableNixpkgsReleaseCheck = false;
  home.shell.enableZshIntegration = false;
  home.stateVersion = "25.11";
}
