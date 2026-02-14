# oxlint

This plugin provides aliases for the [oxlint](https://github.com/oxc-project/oxc) JavaScript/TypeScript linter.

To use it, add `oxlint` to the plugins array in your zshrc file:

```zsh
plugins=(... oxlint)
```

## Aliases

- `oxl` → `oxlint`
- `oxlf` → `oxlint --fix`

## Everyday use cases

- Lint the current project: `oxlint .`
- Fix lintable issues: `oxlint --fix .`

## Recent updates

- Recent oxlint releases focus on expanding rule coverage and bug fixes. See: https://github.com/oxc-project/oxc/releases