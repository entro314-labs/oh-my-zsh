# eslint

This plugin provides aliases for the [ESLint](https://eslint.org/) JavaScript/TypeScript linter.

To use it, add `eslint` to the plugins array in your zshrc file:

```zsh
plugins=(... eslint)
```

## Aliases

- `esl` → `eslint`
- `eslf` → `eslint --fix`
- `eslc` → `eslint --cache`

## Everyday use cases

- Lint a codebase: `eslint .`
- Fix lintable issues: `eslint --fix .`
- Cache results for faster re-runs: `eslint --cache .`

## Recent updates

- ESLint v10.0.0 is a major release with breaking changes and updated runtime requirements. See: https://github.com/eslint/eslint/releases/tag/v10.0.0