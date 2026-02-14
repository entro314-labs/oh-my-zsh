# golangci-lint

This plugin provides aliases and completion for the [golangci-lint](https://golangci-lint.run/) meta-linter.

To use it, add `golangci-lint` to the plugins array in your zshrc file:

```zsh
plugins=(... golangci-lint)
```

## Aliases

- `gcl` → `golangci-lint`
- `gclr` → `golangci-lint run`
- `gclf` → `golangci-lint run --fix`

## Everyday use cases

- Lint the current module: `golangci-lint run`
- Apply auto-fixers where available: `golangci-lint run --fix`
- Lint a subdirectory: `golangci-lint run ./...`

## Recent updates

- See the latest golangci-lint release notes: https://github.com/golangci/golangci-lint/releases