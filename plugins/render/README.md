# render

This plugin adds aliases for the Render CLI.

To use it, add `render` to the plugins array in your zshrc file:

```zsh
plugins=(... render)
```

## Aliases

- `rdr` → `render`
- `rdrd` → `render deploy`
- `rdrh` → `render --help`
- `rdrpsql` → `render psql`
- `rdrws` → `render workspaces`

## Everyday use cases

- Deploy current service: `render deploy`
- Run database queries locally or in CI: `render psql`
- List available workspaces: `render workspaces`
- Discover CLI commands: `render --help`

## Recent updates (as of 2026-02-11)

- `v2.8.0`: `render psql` gained non-interactive `--command/-c` with `-o json|yaml|text` output and passthrough flags; new `render workspaces` command with `-o` output formats.
- `v2.7.0`: added `render blueprint validate`.