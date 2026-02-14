# turbo

This plugin adds aliases for Turborepo.

To use it, add `turbo` to the plugins array in your zshrc file:

```zsh
plugins=(... turbo)
```

## Aliases

- `tb` → `turbo`
- `tbp` → `turbo prune`
- `tbr` → `turbo run`
- `tbrb` → `turbo run build`
- `tbrd` → `turbo run dev`
- `tbrl` → `turbo run lint`
- `tbrt` → `turbo run test`

## Everyday use cases

- Run workspace builds with caching: `turbo run build`
- Run dev tasks across packages: `turbo run dev`
- Run lint or test targets repo-wide: `turbo run lint`, `turbo run test`
- Prune the monorepo for Docker builds: `turbo prune`
- Filter tasks to specific packages: `turbo run build --filter=web`

## Recent updates (as of 2026-02-11)

- `turborepo@2.8.5`: upgraded `tsdown` and `semver` to address vulnerability reports in `@turbo/codemod`.
- `turborepo@2.8.5`: renamed the CLI workspace package to avoid false audit matches.
- `turborepo@2.8.5`: added `Vary: Accept` for the docs markdown endpoint.