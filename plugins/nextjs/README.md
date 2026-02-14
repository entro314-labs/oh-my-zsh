# nextjs

This plugin adds aliases for Next.js.

To use it, add `nextjs` to the plugins array in your zshrc file:

```zsh
plugins=(... nextjs)
```

## Aliases

- `nxt` → `next`
- `nxtb` → `next build`
- `nxtd` → `next dev`
- `nxtl` → `next lint`
- `nxts` → `next start`
- `nxtt` → `next telemetry`

## Everyday use cases

- Run the dev server: `next dev`
- Build for production: `next build`
- Start the production server: `next start`
- Lint the app: `next lint`
- Check telemetry status or disable it: `next telemetry status`, `next telemetry disable`

## Recent updates (as of 2026-02-11)

- `next@16.1.6`: upgraded to `swc` 54.
- `next@16.1.6`: minimal mode response cache uses an invocation-ID scoped LRU cache.
- `next@16.1.6`: LRU sentinel key tweaks for cache behavior.