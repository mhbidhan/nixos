{
  pkgs,
  inputs,
  device,
  lib,
  ...
}: {
  home.packages = with pkgs; [
    # ── Editor ────────────────────────────────────────────────────────────
    inputs.neovim-flake.packages.${pkgs.stdenv.hostPlatform.system}.default

    # ── Build tools ───────────────────────────────────────────────────────
    gcc
    gnumake
    tree-sitter

    # ── Languages ─────────────────────────────────────────────────────────
    cargo
    dotnet-sdk
    fnm
    go
    openjdk
    python3
    rust-analyzer
    rustc

    # ── Node CLI tools ────────────────────────────────────────────────────
    http-server
    nodemon
    prettier
    typescript

    # ── AI tools ──────────────────────────────────────────────────────────
    claude-code
    antigravity-cli
    opencode

    # ── Dev tools ─────────────────────────────────────────────────────────
    air
    delta
    diffnav
    gh
    gh-dash
    git-filter-repo
    insomnia
    lazygit
    lazysql
    postman
    ripgrep
    tmux
    vi-mongo

    # ── System / network tools ────────────────────────────────────────────
    bat
    btop
    cloudflare-warp
    dnsutils
    fastfetch
    htop
    ookla-speedtest
    openssl
    tldr
    tree
    unrar
    unzip
    yazi
    zip

    # ── Media / apps ──────────────────────────────────────────────────────
    google-chrome
    obs-studio
    obsidian
    vlc
  ] ++ lib.optionals (device == "desktop") [
    # ── Desktop-only ──────────────────────────────────────────────────────
    ollama-cuda
  ];
}
