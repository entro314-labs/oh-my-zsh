# vim

This plugin adds config helpers for Vim.

To use it, add `vim` to the plugins array in your zshrc file:

```zsh
plugins=(... vim)
```

## Aliases

- `vimcfg` → open the Vim config in `$VISUAL`/`$EDITOR`
- `vimcfgpath` → print the detected config path

## Config detection

The helper searches these locations (in order):

1. `$XDG_CONFIG_HOME/vim/vimrc`
2. `~/.vimrc`