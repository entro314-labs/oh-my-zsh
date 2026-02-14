# astro

This plugin adds aliases for Astro.

To use it, add `astro` to the plugins array in your zshrc file:

```zsh
plugins=(... astro)
```

## Aliases

- `ast` → `astro`
- `asta` → `astro add`
- `astb` → `astro build`
- `astc` → `astro check`
- `astd` → `astro dev`
- `astp` → `astro preview`
- `asts` → `astro sync`
- `astt` → `astro telemetry`

## Everyday use cases

- Start the dev server: `astro dev`
- Build for production: `astro build`
- Preview the production build: `astro preview`
- Add an integration: `astro add <integration>`
- Type-check project files: `astro check`
- Sync content collections/types: `astro sync`
- Manage telemetry: `astro telemetry disable`

## Recent updates (as of 2026-02-11)

- `astro@5.17.1`: breaking change limited to the experimental Fonts API — removed `getFontBuffer()` from `astro:assets` due to high build memory usage.