# Dotfiles

Fresh Linux setup for zsh, tmux, and Neovim.

## Install

```sh
git clone https://github.com/luc-skywalker/my_dotfiles.git ~/dotfiles
cd ~/dotfiles
bash install.sh
```

The script installs Homebrew when missing, installs the useful packages, links the dotfiles, sets Homebrew zsh as the login shell, and syncs Neovim plugins.

## Git Identity

Set this once on a new machine before committing:

```sh
git config --global user.name "Luke Feng"
git config --global user.email "YOUR_EMAIL@example.com"
```

The installer also sets Neovim as the default Git editor:

```sh
git config --global core.editor nvim
```

## What It Installs

- `zsh`
- `neovim`
- `tmux`
- `lazygit`
- `vim-fugitive` for `:Git ...` commands
- `ripgrep`
- `fd`
- `git`

## Neovim Keys

- `<space>ff`: find files
- `<space>fg`: search text
- `<space>fb`: buffers
- `<space>fr`: recent files
- `<space>e`: file tree
- `<space>gg`: LazyGit
- `<space>gs`: Git status
- `<space>gd`: Git diff
- `<space>gb`: Git blame
- `gcc`: comment line
- `gc`: comment motion or visual selection
- `]h` / `[h`: next or previous git hunk

## Neovim Git Commands

Fugitive adds Git commands inside Neovim:

```vim
:Git
:Git status
:Git diff
:Git blame
```
