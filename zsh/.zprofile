if [[ -x /opt/homebrew/bin/brew ]]; then
    eval "$(brew shellenv)"
fi

if [[ -x $HOME/.local/bin/mise ]]; then
    eval "$($HOME/.local/bin/mise activate zsh --shims)"
fi

export EDITOR="nvim"
export MANPAGER="col -bx | bat -p -l man --color=always | less -FXR"
