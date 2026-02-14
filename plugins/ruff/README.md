# ruff

This plugin provides aliases and completion for the [Ruff](https://docs.astral.sh/ruff/) Python linter and formatter.

To use it, add `ruff` to the plugins array in your zshrc file:

```zsh
plugins=(... ruff)
```

## Aliases

- `ruf` → `ruff`
- `rufc` → `ruff check`
- `ruffix` → `ruff check --fix`
- `ruffmt` → `ruff format`

## Everyday use cases

- Lint a project: `ruff check .`
- Apply autofixes: `ruff check --fix .`
- Format code: `ruff format .`

## Recent updates

- See the latest Ruff release notes: https://github.com/astral-sh/ruff/releases