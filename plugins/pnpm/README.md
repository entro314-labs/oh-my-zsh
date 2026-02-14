# pnpm

This plugin adds aliases and completion for pnpm.

To use it, add `pnpm` to the plugins array in your zshrc file:

```zsh
plugins=(... pnpm)
```

## Aliases

- `pn` → `pnpm`
- `pna` → `pnpm add`
- `pnad` → `pnpm add -D`
- `pnd` → `pnpm dev`
- `pnb` → `pnpm build`
- `pni` → `pnpm install`
- `pnl` → `pnpm list --depth 0`
- `pnp` → `pnpm publish`
- `pnpr` → `pnpm prune`
- `pnr` → `pnpm run`
- `pns` → `pnpm start`
- `pnt` → `pnpm test`
- `pnu` → `pnpm update`
- `pnx` → `pnpm exec`
- `pndlx` → `pnpm dlx`

## Everyday use cases

- Install dependencies: `pnpm install`
- Add a dependency or dev dependency: `pnpm add <pkg>`, `pnpm add -D <pkg>`
- Run a script: `pnpm run <script>`
- Execute a local binary: `pnpm exec <cmd>`
- Use one-off CLIs: `pnpm dlx <pkg>`
- Prune the store: `pnpm prune`

## Recent updates (as of 2026-02-11)

- `pnpm@10.29.2`: reverted a v10.29.1 fix that caused issues with `pnpm run -r` when an empty `pnpm-workspace.yaml` exists.

## Completion

If pnpm is installed, the plugin generates a cached completion script at:

- `$ZSH_CACHE_DIR/completions/_pnpm`