# tauri

This plugin provides aliases and completion for the [Tauri](https://tauri.app/) CLI. It supports both the standalone `tauri` binary and `cargo tauri`.

To use it, add `tauri` to the plugins array in your zshrc file:

```zsh
plugins=(... tauri)
```

## Aliases

- `trd` → `tauri dev` or `cargo tauri dev`
- `trb` → `tauri build` or `cargo tauri build`

## Everyday use cases

- Run the development app: `tauri dev`
- Build production bundles: `tauri build`

## Recent updates

- See the latest Tauri release notes: https://github.com/tauri-apps/tauri/releases