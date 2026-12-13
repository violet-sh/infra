{ pkgs, ... }:
{
  programs = {
    bun.enable = true;

    java = {
      enable = true;
      package = pkgs.jdk25;
    };
  };

  home.packages = with pkgs; [
    # C/C++
    cmake
    gnumake
    libgcc
    mold
    ninja
    pkg-config
    rocmPackages.clang

    # Containers
    firecracker
    firectl
    kraft
    podman-compose
    podman-tui

    # BEAM
    beamPackages.expert
    beamPackages.elixir
    beamPackages.erlang
    erlang-language-platform
    gleam

    # JavaScript
    deno
    nodejs
    pnpm
    yarn
    zola

    # Nix
    nil
    nixd

    # Ocaml
    ocaml
    ocamlformat
    ocamlPackages.ocaml-lsp

    # Prolog
    swi-prolog-gui

    # Python
    python3
    uv

    # Rust
    (rust-bin.selectLatestNightlyWith (
      toolchain: toolchain.default.override { extensions = [ "rust-src" ]; }
    ))
    rust-analyzer

    # Tools
    bombardier
    hyperfine
    tokei
  ];

  home.file.".cargo/config.toml".text = ''
    [target.x86_64-unknown-linux-gnu]
    linker = "clang"
    rustflags = ["-C", "link-arg=--ld-path=mold"]
  '';
}
