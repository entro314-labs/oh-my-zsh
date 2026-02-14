# alacritty

This plugin adds aliases and config helpers for Alacritty.

To use it, add `alacritty` to the plugins array in your zshrc file:

```zsh
plugins=(... alacritty)
```

## Aliases

- `alac` → `alacritty`
- `alcfg` → open the Alacritty config in `$VISUAL`/`$EDITOR`
- `alcfgpath` → print the detected config path

## Config detection

The helper searches these locations (in order):

1. `$XDG_CONFIG_HOME/alacritty/alacritty.toml`
2. `$XDG_CONFIG_HOME/alacritty/alacritty.yml`
3. `$XDG_CONFIG_HOME/alacritty/alacritty.yaml`