#!/bin/bash -e

dotfiles_dir=$(dirname "$(realpath "$0")")

function is_mac() {
    [[ $(uname) == Darwin ]]
}

function get_config_names() {
    echo starship nvim
    if is_mac; then
        echo sheldon git claude ghostty
    fi
}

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

function install_tools() {
    if is_mac; then
        command -v brew > /dev/null || /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
        [[ -x /opt/homebrew/bin/brew ]] && eval "$(/opt/homebrew/bin/brew shellenv)"
    fi

    [[ -x ${HOME}/.local/bin/mise ]] || curl -fsSL https://mise.run | sh
    [[ -x ${HOME}/.local/bin/claude ]] || curl -fsSL https://claude.ai/install.sh | bash
}

function link_configs() {
    if is_mac; then
        link zsh/.zshenv .zshenv
        link zsh .config/zsh
    fi

    link config/mise/config.toml .config/mise/config.toml
    for name in $(get_config_names); do
        link "config/${name}" ".config/${name}"
    done
}

function install_packages() {
    if is_mac && [[ ${BREW_INSTALL} -eq 1 ]]; then
        brew bundle install --file "${dotfiles_dir}/brew/Brewfile"
    fi

    (cd "${HOME}" && "${HOME}/.local/bin/mise" install)
}

install_tools
link_configs
install_packages
