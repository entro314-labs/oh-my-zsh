# railway

This plugin adds aliases for the Railway CLI.

To use it, add `railway` to the plugins array in your zshrc file:

```zsh
plugins=(... railway)
```

## Aliases

- `rw` → `railway`
- `rwd` → `railway dev`
- `rwe` → `railway environment`
- `rwec` → `railway environment config`
- `rwlink` → `railway link`
- `rwlogs` → `railway logs`
- `rwopen` → `railway open`
- `rwr` → `railway run`
- `rwstatus` → `railway status`
- `rwup` → `railway up`
- `rwvars` → `railway variables`

## Everyday use cases

- Run locally with Railway runtime: `railway dev`
- Deploy current service: `railway up`
- View logs: `railway logs`
- Open service dashboard: `railway open`
- Manage service env/vars: `railway variables`, `railway environment`
- Run one-off commands: `railway run`

## Recent updates (as of 2026-02-11)

- `v4.29.0`: build logs now show error-level indicators for clearer diagnostics.
- `v4.28.0`: token-based auth skips the 2FA prompt.
- `v4.27.2`: added `--2fa-code` flag for non-interactive 2FA verification.
- `v4.27.0`: introduced `railway environment config` subcommand.