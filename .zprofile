# Use the native Homebrew installation when available.
if [[ $(uname -m) == arm64 && -x /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [[ -x /usr/local/bin/brew ]]; then
  eval "$(/usr/local/bin/brew shellenv)"
fi

typeset -U path
[[ ! -d "$HOME/.local/bin" ]] || path=("$HOME/.local/bin" $path)
