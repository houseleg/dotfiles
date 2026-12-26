#!/bin/bash -e

dotfiles_dir=$(dirname "$(realpath "$0")")
config_names=(sheldon starship git claude ghostty nvim)

function link() {
    local source=${dotfiles_dir}/$1
    local target=${HOME}/$2

    mkdir -p "$(dirname "${target}")"

    if [[ -L ${target} ]]; then
        unlink "${target}"
    elif [[ -e ${target} ]]; then
        mv "${target}" "${target}.$(date +%Y%m%d%H%M%S).bak"
    fi

    ln -s "${source}" "${target}"
}

command -v brew > /dev/null || /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
[[ -x ${HOME}/.local/bin/mise ]] || curl -fsSL https://mise.run | sh
[[ -x ${HOME}/.local/bin/claude ]] || curl -fsSL https://claude.ai/install.sh | bash

[[ -x /opt/homebrew/bin/brew ]] && eval "$(/opt/homebrew/bin/brew shellenv)"

link zsh/.zshenv .zshenv
link config/mise/config.toml .config/mise/config.toml
link zsh .config/zsh

for name in "${config_names[@]}"; do
    link "config/${name}" ".config/${name}"
done

if [[ ${BREW_INSTALL} -eq 1 ]]; then
    brew bundle install --file "${dotfiles_dir}/brew/Brewfile"
fi

(cd "${HOME}" && "${HOME}/.local/bin/mise" install)
