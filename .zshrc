export HOMEBREW_NO_ENV_HINTS=1
export ZSH="${ZSH:-$HOME/.oh-my-zsh}"
ZSH_THEME="apple"

if [[ -r "$ZSH/oh-my-zsh.sh" ]]; then
  plugins=(git)
  for plugin_name in zsh-autosuggestions zsh-completions zsh-syntax-highlighting; do
    if [[ -d "${ZSH_CUSTOM:-$ZSH/custom}/plugins/$plugin_name" ]]; then
      plugins+=("$plugin_name")
    fi
  done
  unset plugin_name
  source "$ZSH/oh-my-zsh.sh"
fi
