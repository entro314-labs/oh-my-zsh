# remix

This plugin adds aliases for Remix.

To use it, add `remix` to the plugins array in your zshrc file:

```zsh
plugins=(... remix)
```

## Aliases

- `rmx` → `remix`
- `rmxb` → `remix build`
- `rmxd` → `remix dev`
- `rmxg` → `remix generate`
- `rmxr` → `remix routes`
- `rmxs` → `remix start`

## Everyday use cases

- Run the dev server: `remix dev`
- Build for production: `remix build`
- Start the production server: `remix start`
- Generate files and config: `remix generate`
- Inspect route manifest: `remix routes`

## Recent updates (as of 2026-02-11)

- `remix@3.0.0-alpha.2`: bumped `@remix-run/*` dependencies across the monorepo.
- `remix@3.0.0-alpha.2`: added `package.json` export `remix/route-pattern/specificity` for re-exported APIs.