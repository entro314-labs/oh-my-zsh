# nx

This plugin adds aliases for Nx.

To use it, add `nx` to the plugins array in your zshrc file:

```zsh
plugins=(... nx)
```

## Aliases

- `nxb` → `nx build`
- `nxg` → `nx generate`
- `nxgraph` → `nx graph`
- `nxl` → `nx lint`
- `nxr` → `nx run`
- `nxrm` → `nx run-many`
- `nxreset` → `nx reset`
- `nxs` → `nx serve`
- `nxtest` → `nx test`

## Everyday use cases

- Build a project: `nx build <project>`
- Run unit tests: `nx test <project>`
- Lint a project: `nx lint <project>`
- Generate code and workspace config: `nx generate <generator> <name>`
- Run a custom target: `nx run <project>:<target>`
- Run tasks across multiple projects: `nx run-many --target=build --projects=app1,app2`
- Visualize workspace dependencies: `nx graph`
- Reset the Nx daemon/cache: `nx reset`

## Recent updates (as of 2026-02-11)

- `nx@22.5.0`: display batch tasks in the TUI and improve inline TUI behavior.
- `nx@22.5.0`: improved `configure-ai-agents` (copies Nx skills/subagents/plugins) and AI agent rules for `CLAUDE.md` generation.
- `nx@22.5.0`: security fix to prevent command injection in `getNpmPackageVersion`.