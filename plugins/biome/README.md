# biome

This plugin provides aliases and completion for the [Biome](https://biomejs.dev/) formatter and linter.

To use it, add `biome` to the plugins array in your zshrc file:

```zsh
plugins=(... biome)
```

## Aliases

- `bio` → `biome`
- `bioc` → `biome check`
- `biof` → `biome check --apply`
- `biofmt` → `biome format`

## Everyday use cases

- Run checks across the workspace: `biome check .`
- Apply fixes while checking: `biome check --apply .`
- Format a file or folder: `biome format path/to/file_or_dir`

## Recent updates

- Biome 2.3.14 introduced new lint rules like `useGlobalThis` and `noRedundantDefaultExport`, plus fixes in `useExhaustiveDependencies` and HTML parsing. See: https://github.com/biomejs/biome/releases