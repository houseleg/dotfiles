typeset -U PATH path FPATH fpath

export XDG_CONFIG_HOME=$HOME/.config
export XDG_DATA_HOME=$HOME/.local/share
export ZDOTDIR=$XDG_CONFIG_HOME/zsh
export STARSHIP_CONFIG=$XDG_CONFIG_HOME/starship/starship.toml
[[ $OSTYPE == darwin* ]] && export CLAUDE_CONFIG_DIR=$XDG_CONFIG_HOME/claude

skip_global_compinit=1

[[ -r ${HOME}/.zshenv.local ]] && source ${HOME}/.zshenv.local || true
