# oxfmt

This plugin provides aliases for the [oxfmt](https://github.com/oxc-project/oxc) formatter.

To use it, add `oxfmt` to the plugins array in your zshrc file:

```zsh
plugins=(... oxfmt)
```

## Aliases

- `oxf` → `oxfmt`
- `oxfw` → `oxfmt --write`

## Everyday use cases

- Format files in place: `oxfmt --write path/to/file`
- Format files and print output: `oxfmt path/to/file`

## Recent updates

- Recent oxfmt releases include formatting stability fixes and performance improvements. See: https://github.com/oxc-project/oxc/releases