{pkgs, ...}: {
  programs.zsh = {
    enable = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    plugins = [
      {
        name = "powerlevel10k";
        src = pkgs.zsh-powerlevel10k;
        file = "share/zsh-powerlevel10k/powerlevel10k.zsh-theme";
      }
    ];

    initContent = ''
      export PATH="$HOME/.local/share/bin:$PATH"
      export PATH="$HOME/.local/bin:$PATH"
      export PATH="$HOME/my-scripts:$PATH"
      export EDITOR=nvim
      export VISUAL=nvim
      export GOPATH=$HOME/go
      export GOBIN=$HOME/go/bin
      export PATH="$PATH:$GOBIN"
      export DOCKER_HOST="unix:///var/run/docker.sock"
      export ATAC_KEY_BINDINGS="$HOME/.config/atac/key_bindings.toml"

      alias lgit="lazygit"
      alias ldocker="lazydocker"

      bindkey '^@' autosuggest-accept

      eval "$(fnm env --use-on-cd --shell zsh)"

      [[ -f ~/.config/zsh/.p10k.zsh ]] && source ~/.config/zsh/.p10k.zsh
    '';
  };

  home = {
    packages = with pkgs; [fnm];
    file.".config/zsh/.p10k.zsh".source = ../configs/p10k.zsh;
  };
}
