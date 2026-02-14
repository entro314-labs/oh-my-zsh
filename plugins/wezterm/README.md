# wezterm

This plugin adds aliases and config helpers for WezTerm.

To use it, add `wezterm` to the plugins array in your zshrc file:

```zsh
plugins=(... wezterm)
```

## Aliases

- `wz` → `wezterm`
- `wzcfg` → open the WezTerm config in `$VISUAL`/`$EDITOR`
- `wzcfgpath` → print the detected config path

## Config detection

The helper searches these locations (in order):

1. `$XDG_CONFIG_HOME/wezterm/wezterm.lua`
2. `~/.wezterm.lua`