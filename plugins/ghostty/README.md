# ghostty

This plugin adds aliases and config helpers for Ghostty.

To use it, add `ghostty` to the plugins array in your zshrc file:

```zsh
plugins=(... ghostty)
```

## Aliases

- `gty` → `ghostty`
- `gtycfg` → open the Ghostty config in `$VISUAL`/`$EDITOR`
- `gtycfgpath` → print the detected config path

## Config detection

The helper searches these locations (in order):

1. `$XDG_CONFIG_HOME/ghostty/config`
2. `~/.ghostty`