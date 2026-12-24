local dotfiles_dir=$(dirname $(dirname $(realpath ${(%):-%x})))

bindkey -d
bindkey '^[a' vi-beginning-of-line
bindkey '^[g' vi-end-of-line
bindkey '^[e' vi-forward-blank-word-end
bindkey '^[u' kill-whole-line
bindkey '^[w' vi-backward-kill-word
bindkey '^[f' vi-forward-word
bindkey '^[b' vi-backward-word

DIRSTACKSIZE=100

HISTFILE=$HOME/.zsh_history
HISTORY_IGNORE="(cd|(cd *)|exit|ls|(ls *)|pwd)"
HISTSIZE=10000
SAVEHIST=10000

setopt AUTO_PUSHD
setopt PUSHD_IGNORE_DUPS
setopt EXTENDED_HISTORY
setopt HIST_ALLOW_CLOBBER
setopt HIST_FCNTL_LOCK
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_NO_FUNCTIONS
setopt HIST_NO_STORE
setopt HIST_REDUCE_BLANKS
setopt HIST_VERIFY
setopt INC_APPEND_HISTORY_TIME
setopt NO_BEEP

autoload -Uz select-word-style
select-word-style default
zstyle ':zle:*' word-style unspecified
zstyle ':zle:*' word-chars " ÷:@+|."

autoload -Uz compinit
autoload -U +X bashcompinit && bashcompinit

eval "$(mise activate zsh)"
eval "$(sheldon source)"
eval "$(starship init zsh)"
eval "$(fzf --zsh)"

if [[ -n ${HOMEBREW_PREFIX} ]]; then
    fpath=(${HOMEBREW_PREFIX}/share/zsh/site-functions $fpath)
fi

compdump_cache=${dotfiles_dir}/zsh/completions/.zcompdump
if [[ -f ${compdump_cache} ]]; then
    compinit -C -d ${compdump_cache}
else
    mkdir -p ${compdump_cache:h}
    compinit -d ${compdump_cache}
fi
unset compdump_cache

eval "$(gh completion -s zsh)"
if [[ -f ${CLOUDSDK_ROOT_DIR}/completion.zsh.inc ]]; then
    source ${CLOUDSDK_ROOT_DIR}/completion.zsh.inc
fi

alias g='repo=$(ghq root)/$(ghq list | fzf --reverse) && cd $repo'
alias gc='repo=$(ghq root)/$(ghq list | fzf --reverse) && cursor $repo'
alias gv='repo=$(ghq root)/$(ghq list | fzf --reverse) && code $repo'
