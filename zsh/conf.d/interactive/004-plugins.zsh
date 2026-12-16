add-plugin() {
  url=$1
  name=$(basename "$url")
  dir=$XDG_DATA_HOME/zsh-plugins/$name

  if ! [[ -d "$dir" ]]; then
    git clone "$url" "$dir"
  fi

  for source in "$dir"/*.plugin.zsh; do
    source "$source"
  done
}

ZVM_INIT_MODE=sourcing

# fzf-tab must come before plugins that wrap widgets (zsh-autosuggestions, and
# zsh-vi-mode, which in sourcing mode makes zsh-autosuggestions wrap them at once)
add-plugin "https://github.com/zsh-users/zsh-completions"
add-plugin "https://github.com/Aloxaf/fzf-tab"
add-plugin "https://github.com/zsh-users/zsh-autosuggestions"
add-plugin "https://github.com/zsh-users/zsh-syntax-highlighting"
add-plugin "https://github.com/jeffreytse/zsh-vi-mode"
