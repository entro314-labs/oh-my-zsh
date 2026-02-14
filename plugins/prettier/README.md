# prettier

This plugin provides aliases for the [Prettier](https://prettier.io/) code formatter.

To use it, add `prettier` to the plugins array in your zshrc file:

```zsh
plugins=(... prettier)
```

## Aliases

- `pret` → `prettier`
- `pretw` → `prettier --write`
- `pretc` → `prettier --check`

## Everyday use cases

- Format files in place: `prettier --write .`
- Check formatting in CI: `prettier --check .`
- Format a specific file: `prettier --write path/to/file`

## Recent updates

- Prettier 3.8.1 adds typed `printers` in plugin type declarations. See: https://github.com/prettier/prettier/blob/main/CHANGELOG.md#381