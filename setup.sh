#!/bin/bash -e

function replace_symlink() {
    source=$1
    target=$2

    target_dir=$(dirname $target)
    mkdir -p $target_dir

    if [[ -L $target ]]; then
        unlink $target
    elif [[ -e $target ]]; then
        mv $target $target.$(date +%Y%m%d%H%M%S).bak
    fi

    ln -sf $source $target
}

dotfiles_dir=$(dirname $(realpath $0))
echo "Dotfiles directory: ${dotfiles_dir}"

if ! [[ $(type brew) > /dev/null ]]; then
    echo "Homebrew not found; installing..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

if [[ ${BREW_INSTALL} -eq 1 ]]; then
    brew_dir=${dotfiles_dir}/brew
    echo "Installing Homebrew packages from ${brew_dir}/Brewfile"
    brew bundle install --file ${brew_dir}/Brewfile
fi

if ! [[ -x ${HOME}/.local/bin/mise ]]; then
    echo "mise not found; installing..."
    curl -fsSL https://mise.run | sh
fi

echo "Setting up zsh configuration files..."
zsh_dir=${dotfiles_dir}/zsh
replace_symlink ${zsh_dir}/.zshenv ${HOME}/.zshenv
replace_symlink ${zsh_dir} ${HOME}/.config/zsh

echo "Setting up mise configuration file..."
mise_dir=${dotfiles_dir}/config/mise
replace_symlink "${mise_dir}/config.toml" "${HOME}/.config/mise/config.toml"
(cd ${HOME} && ${HOME}/.local/bin/mise install)

echo "Setting up other configuration files..."
replace_symlink ${dotfiles_dir}/config/sheldon ${HOME}/.config/sheldon
replace_symlink ${dotfiles_dir}/config/starship ${HOME}/.config/starship
replace_symlink ${dotfiles_dir}/config/git ${HOME}/.config/git
replace_symlink ${dotfiles_dir}/config/claude ${HOME}/.config/claude
replace_symlink ${dotfiles_dir}/config/ghostty ${HOME}/.config/ghostty
replace_symlink ${dotfiles_dir}/config/nvim ${HOME}/.config/nvim

if ! [[ -x ${HOME}/.local/bin/claude ]]; then
    echo "Claude Code not found; installing..."
    curl -fsSL https://claude.ai/install.sh | bash
fi
