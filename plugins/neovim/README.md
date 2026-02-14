# neovim

This plugin adds aliases and config helpers for Neovim.

To use it, add `neovim` to the plugins array in your zshrc file:

```zsh
plugins=(... neovim)
```

## Aliases

- `nv` → `nvim`
- `nvcfg` → open the Neovim config in `$VISUAL`/`$EDITOR`
- `nvcfgpath` → print the detected config path

## Config detection

The helper searches these locations (in order):

1. `$XDG_CONFIG_HOME/nvim/init.lua`
2. `$XDG_CONFIG_HOME/nvim/init.vim`
3. `~/.nvimrc`