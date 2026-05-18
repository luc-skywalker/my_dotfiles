#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BREW_BIN="/home/linuxbrew/.linuxbrew/bin/brew"
ZSH_BIN="/home/linuxbrew/.linuxbrew/bin/zsh"

log() {
    printf '\n==> %s\n' "$1"
}

backup_path() {
    local path="$1"

    if [ -L "$path" ] || [ -e "$path" ]; then
        if [ "$(readlink "$path" 2>/dev/null || true)" = "$2" ]; then
            return
        fi

        local backup="${path}.bak.$(date +%Y%m%d%H%M%S)"
        mv "$path" "$backup"
        printf 'Backed up %s to %s\n' "$path" "$backup"
    fi
}

link_file() {
    local source="$1"
    local target="$2"

    mkdir -p "$(dirname "$target")"
    backup_path "$target" "$source"
    ln -sfn "$source" "$target"
    printf 'Linked %s -> %s\n' "$target" "$source"
}

install_homebrew() {
    if command -v brew >/dev/null 2>&1; then
        return
    fi

    if [ -x "$BREW_BIN" ]; then
        eval "$("$BREW_BIN" shellenv)"
        return
    fi

    log "Installing Homebrew"
    if ! command -v curl >/dev/null 2>&1; then
        printf 'curl is required to install Homebrew. Install curl, then rerun this script.\n' >&2
        exit 1
    fi

    NONINTERACTIVE=1 /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    eval "$("$BREW_BIN" shellenv)"
}

install_packages() {
    log "Installing packages"
    brew install git zsh neovim tmux lazygit ripgrep fd
}

link_dotfiles() {
    log "Linking dotfiles"
    link_file "$DOTFILES_DIR/zsh/.zshrc" "$HOME/.zshrc"
    link_file "$DOTFILES_DIR/nvim/init.vim" "$HOME/.config/nvim/init.vim"
    link_file "$DOTFILES_DIR/tmux/.tmux.conf" "$HOME/.tmux.conf"
}

setup_zsh() {
    log "Configuring zsh"

    if [ ! -x "$ZSH_BIN" ]; then
        printf 'Expected zsh at %s, but it was not found.\n' "$ZSH_BIN" >&2
        return
    fi

    if ! grep -qxF "$ZSH_BIN" /etc/shells; then
        printf 'Adding %s to /etc/shells; sudo may prompt for your password.\n' "$ZSH_BIN"
        echo "$ZSH_BIN" | sudo tee -a /etc/shells >/dev/null
    fi

    local current_shell
    current_shell="$(getent passwd "$USER" | awk -F: '{print $7}')"
    if [ "$current_shell" != "$ZSH_BIN" ]; then
        printf 'Changing login shell to %s; sudo may prompt for your password.\n' "$ZSH_BIN"
        sudo chsh -s "$ZSH_BIN" "$USER"
    fi
}

install_nvim_plugins() {
    log "Installing Neovim plugins"
    nvim --headless '+Lazy! sync' '+qa'
}

setup_git() {
    log "Configuring Git"
    git config --global core.editor nvim
}

main() {
    install_homebrew
    install_packages
    link_dotfiles
    setup_git
    setup_zsh
    install_nvim_plugins

    log "Done"
    printf 'Open a new terminal, or run: exec %s\n' "$ZSH_BIN"
}

main "$@"
