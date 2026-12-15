{pkgs, config, ...}: {
  programs.zsh = {
    enable = true;
    dotDir = config.home.homeDirectory;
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

      # Navigation
      alias ..="cd .."
      alias ...="cd ../.."
      alias ....="cd ../../.."

      # eza (ls replacement)
      alias ls="eza --icons=auto"
      alias l="eza -lh --icons=auto"
      alias ll="eza -l --icons=auto"
      alias la="eza -lah --icons=auto"
      alias lt="eza --tree --icons=auto"

      # Lazy TUIs
      alias lg="lazygit"
      alias ldoc="lazydocker"
      alias lsql="lazysql"
      alias lc="lazycurl"

      bindkey '^@' autosuggest-accept

      eval "$(fnm env --use-on-cd --shell zsh)"

      [[ -f ~/.config/zsh/.p10k.zsh ]] && source ~/.config/zsh/.p10k.zsh
    '';
  };

  home = {
    packages = with pkgs; [eza fnm];
    file.".config/zsh/.p10k.zsh".source = ../configs/p10k.zsh;
  };
}
