{ pkgs, ... }:
{
  imports = [
    ./development.nix
    ./firefox.nix
    ./hyprland
    ./waybar
    ./zeditor.nix
  ];

  home = {
    packages = with pkgs; [
      # Browsers
      brave
      mullvad-browser
      tor-browser

      # Apps
      ardour
      aseprite
      bitwarden-desktop
      blender
      blockbench
      coppwr
      davinci-resolve
      drawio
      ente-auth
      ente-desktop
      foliate
      gimp
      godot
      handbrake
      image-roll
      inkscape
      keepassxc
      kdePackages.filelight
      musescore
      newsflash
      omnissa-horizon-client
      prismlauncher
      protonmail-desktop
      proton-vpn
      pwvucontrol
      signal-desktop
      simplex-chat-desktop
      slack
      sparrow-wifi
      spotify
      teams-for-linux
      transmission_4-qt
      vesktop
      video-trimmer
      vlc
      wavemon
      yaak
      zoom-us

      # Jetbrains
      android-studio
      # clion
      datagrip
      goland
      intellij-idea
      pycharm
      # rider
      rust-rover
      webstorm

      # LibreOffice
      libreoffice-qt
      hunspellDicts.en_US-large
      hyphenDicts.en_US

      # Typesetting
      texliveSmall
      tinymist
      typst

      # Tools
      packwiz
      pandoc
      pastel
      presenterm

      # GPU CLIs
      glmark2
      mesa-demos
      vulkan-tools

      # Misc
      networkmanagerapplet
    ];

    sessionVariables = {
      SSH_AUTH_SOCK = "/home/violet/.bitwarden-ssh-agent.sock";
    };
  };

  programs = {
    mangohud.enable = true;

    alacritty = {
      enable = true;
      settings.window.padding = {
        x = 5;
        y = 5;
      };
    };

    chromium = {
      enable = true;
      package = pkgs.ungoogled-chromium;
    };

    ghostty = {
      enable = true;
    };

    obs-studio = {
      enable = true;
      plugins = with pkgs.obs-studio-plugins; [
        wlrobs
        obs-vkcapture
        obs-pipewire-audio-capture
      ];
    };

    vscodium = {
      enable = true;
      profiles.default.extensions = with pkgs.vscode-extensions; [
        # ardenivanov.svelte-intellisense
        astro-build.astro-vscode
        christian-kohler.path-intellisense
        codezombiech.gitignore
        davidlday.languagetool-linter
        dbaeumer.vscode-eslint
        denoland.vscode-deno
        eamodio.gitlens
        elixir-lsp.vscode-elixir-ls
        esbenp.prettier-vscode
        github.vscode-github-actions
        gleam.gleam
        golang.go
        jnoortheen.nix-ide
        llvm-vs-code-extensions.vscode-clangd
        mkhl.direnv
        ms-python.debugpy
        ms-python.python
        ms-toolsai.jupyter
        # ms-vscode.cpptools
        ms-vscode.cmake-tools
        # oscarotero.vento-syntax
        rust-lang.rust-analyzer
        # slevesque.shader
        svelte.svelte-vscode
        tamasfe.even-better-toml
        unifiedjs.vscode-mdx
        vadimcn.vscode-lldb
        vscjava.vscode-java-pack
        yzhang.markdown-all-in-one
      ];
    };
  };

  xdg = {
    mimeApps.defaultApplications = {
      "text/html" = "firefox.desktop";
      "x-scheme-handler/http" = "firefox.desktop";
      "x-scheme-handler/https" = "firefox.desktop";
      "x-scheme-handler/unknown" = "firefox.desktop";
      "inode/directory" = "thunar.desktop";
    };
  };
}
