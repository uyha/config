if [[ -d "$XDG_DATA_HOME/zsh-completions" ]]; then
  export fpath=("$XDG_DATA_HOME/zsh-completions" $fpath)
fi

if is-tmux; then
  return 0
fi

export HOMEBREW_NO_ENV_HINTS=1

# zsh-autosuggestions
export ZSH_AUTOSUGGEST_STRATEGY=(history completion)

# jeffreytse/zsh-vi-mode
export ZVM_SYSTEM_CLIPBOARD_ENABLED=true

export HISTFILE="$HOME/.zsh_history"
export HISTSIZE=10000
export SAVEHIST=10000

if command -v nvim &>/dev/null; then
  export MANPAGER="nvim +Man!"
fi

# Catppuccin for fzf
export FZF_DEFAULT_OPTS=" \
--color=bg+:#313244,bg:#1e1e2e,spinner:#f5e0dc,hl:#f38ba8 \
--color=fg:#cdd6f4,header:#f38ba8,info:#cba6f7,pointer:#f5e0dc \
--color=marker:#f5e0dc,fg+:#cdd6f4,prompt:#cba6f7,hl+:#f38ba8"

if [[ -d /var/lib/flatpak/exports/share ]]; then
  export XDG_DATA_DIRS="$XDG_DATA_DIRS:/var/lib/flatpak/exports/share"
fi

if [[ -d "$XDG_DATA_HOME/flatpak/exports/share" ]]; then
  export XDG_DATA_DIRS="$XDG_DATA_DIRS:$XDG_DATA_HOME/flatpak/exports/share"
fi

if exists nvim; then
  export SUDO_EDITOR=$(which nvim)
  export EDITOR=$(which nvim)
fi

export ZIG_BUILD_ERROR_STYLE=minimal_clear
