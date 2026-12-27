{
  inputs,
  lib,
  pkgs,
  ...
}:
let
  flyctl = pkgs.flyctl.overrideAttrs (
    lib.optionalAttrs pkgs.stdenv.hostPlatform.isDarwin {
      checkFlags = [ "-skip=TestSetupGitHubActionsToken|TestVersionWithoutHostname" ];
    }
  );

  pythonEnv = pkgs.python3.withPackages (
    ps: with ps; [
      pip
      virtualenv
      requests
    ]
  );

  ruby = pkgs.ruby_4_0;
  rubyEnv = ruby.withPackages (_: builtins.attrValues (ruby.buildGems ./ruby/gemset.nix));

  trunk = inputs.trunk.packages.${pkgs.stdenv.hostPlatform.system}.default;

  z = pkgs.fetchFromGitHub {
    owner = "rupa";
    repo = "z";
    rev = "v1.12";
    hash = "sha256-HpZBhYgaLnF3SNhsx26U0uoXEOkgmw67q6oG1QbHX4E=";
  };
in
{
  imports = [ inputs.kata.homeModules.default ];

  home.enableNixpkgsReleaseCheck = false;
  home.shell.enableZshIntegration = false;
  home.stateVersion = "25.11";

  home.packages = with pkgs; [
    chezmoi
    cmakelint
    deadnix
    delta
    dust
    entr
    eza
    fd
    ffmpeg
    flyctl
    fzf
    gh
    git
    git-lfs
    gnupg
    graphviz
    hyperfine
    jq
    lazydocker
    lua-language-server
    luaPackages.luacheck
    luarocks
    mise
    neovim-unwrapped
    nil
    nixfmt
    opencode
    pandoc
    pythonEnv
    railway
    ripgrep
    rubyEnv
    sd
    sqlite
    statix
    stylua
    tectonic
    tmux
    tmuxinator
    tokei
    tree-sitter
    trunk
    uv
    vikunja-cli
    yq-go
  ];

  home.sessionPath = [ "$HOME/.local/share/gem/ruby/${ruby.version.libDir}/bin" ];
  home.sessionVariables = lib.optionalAttrs pkgs.stdenv.hostPlatform.isLinux {
    TMUX_TMPDIR = ''''${XDG_RUNTIME_DIR:-"/run/user/$(id -u)"}'';
  };

  home.file."z/z.sh".source = "${z}/z.sh";

  xdg.configFile."vikunja-cli/config.toml".text = ''
    url = "https://vikunja.matheusfdl.dev"
  '';

  programs.bat = {
    enable = true;
    config = {
      theme = "ansi";
      "italic-text" = "always";
      paging = "never";
    };
  };

  programs.btop = {
    enable = true;
    settings = {
      color_theme = "tokyo-night";
      theme_background = false;
      force_tty = true;
      vim_keys = true;
      graph_symbol = "tty";
      proc_sorting = "user";
      cpu_graph_upper = "total";
      cpu_graph_lower = "total";
      base_10_sizes = true;
      show_disks = false;
      show_battery = false;
      shown_gpus = "nvidia amd intel";
      save_config_on_exit = false;
    };
  };

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };

  programs.kata.enable = false;

  programs.lazygit = {
    enable = true;
    settings = {
      git = {
        overrideGpg = true;
        diffRenderers = [
          {
            colorArg = "always";
            command = "delta --paging=never";
          }
        ];
      };
      notARepository = "quit";
      promptToReturnFromSubprocess = false;
      keybinding.universal.edit = "<c-c>";
      os.editPreset = "nvim";
    };
  };
}
