# dotfiles

A collection of useful odds and ends, kept as minimal as possible.

## Tools

- [Alacritty][alacritty]
- [Neovim][neovim] with Lua-based configuration
- [tmux][]
- [Zsh][zsh]

[alacritty]: https://alacritty.org
[neovim]: https://neovim.io
[tmux]: https://github.com/tmux/tmux/wiki
[zsh]: https://www.zsh.org

## Installation

Clone the repo, then run the install script:

```shell
git clone <repo-url> ~/workspace/dotfiles
cd ~/workspace/dotfiles
./install.sh
```

The script:
- Sets `ZDOTDIR` in `/etc/zshenv` so zsh loads config directly from this repo (requires `sudo`)
- Symlinks `nvim/` to `~/.config/nvim`
- Symlinks `tmux.conf` to `~/.tmux.conf`
- Symlinks `alacritty.toml` to `~/.config/alacritty/alacritty.toml`

It is safe to run more than once — existing links are left in place.
