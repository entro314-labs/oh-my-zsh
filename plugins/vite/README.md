# vite

This plugin adds aliases for Vite.

To use it, add `vite` to the plugins array in your zshrc file:

```zsh
plugins=(... vite)
```

## Aliases

- `vt` → `vite`
- `vtb` → `vite build`
- `vtd` → `vite dev`
- `vtp` → `vite preview`

## Everyday use cases

- Start the dev server: `vite dev`
- Build for production: `vite build`
- Preview the production build locally: `vite preview`
- Use a custom config file: `vite --config vite.staging.ts`
- Run with a specific mode: `vite --mode staging`

## Recent updates (as of 2026-02-11)

- `create-vite@8.3.0`: added AI agent experience (AX) support, added an Ember template, and shows descriptions for template variants.
- `create-vite@8.3.0`: switched scaffolding to use Vite 8 beta instead of rolldown-vite.
- `create-vite@8.3.0`: fixes for custom command flow (avoid empty directory creation and skip irrelevant “immediate” prompts).