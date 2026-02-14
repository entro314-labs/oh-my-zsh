# Bun Plugin

This plugin sets up completion and aliases for [Bun](https://bun.sh).

To use it, add `bun` to the plugins array in your zshrc file:

```zsh
plugins=(... bun)
```

## Aliases

- `bn` → `bun`
- `bna` → `bun add`
- `bnd` → `bun dev`
- `bni` → `bun install`
- `bnr` → `bun run`
- `bnt` → `bun test`

## Everyday use cases

- Install dependencies: `bun install`
- Add a dependency: `bun add <pkg>`
- Run scripts: `bun run <script>`
- Start a dev server: `bun dev`
- Run tests: `bun test`
- Upgrade Bun: `bun upgrade`

## Recent updates (as of 2026-02-11)

- `bun@1.3.9`: `bun run --parallel` and `bun run --sequential` for running multiple scripts with prefixed output.
- `bun@1.3.9`: `bun:test` `mock()`/`spyOn()` now support `Symbol.dispose` for automatic cleanup with `using`.
- `bun@1.3.9`: `NO_PROXY` now respected even when a proxy is explicitly provided to `fetch()`/`WebSocket()`.

## Cache

This plugin caches the completion script and is automatically updated when the
plugin is loaded, which is usually when you start up a new terminal emulator.

The cache is stored at:

- `$ZSH_CACHE_DIR/completions/_bun_` completions script
