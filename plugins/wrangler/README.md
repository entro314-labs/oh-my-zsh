# wrangler

This plugin adds aliases for Wrangler, covering Cloudflare Workers and Pages.

To use it, add `wrangler` to the plugins array in your zshrc file:

```zsh
plugins=(... wrangler)
```

## Aliases

- `wr` → `wrangler`
- `wrd` → `wrangler dev`
- `wrdep` → `wrangler deploy`
- `wrkv` → `wrangler kv`
- `wrp` → `wrangler pages`
- `wrpd` → `wrangler pages dev`
- `wrpp` → `wrangler pages publish`
- `wrpdd` → `wrangler pages deployment delete`
- `wrppl` → `wrangler pages project list`
- `wrpplj` → `wrangler pages project list --json`
- `wrt` → `wrangler tail`
- `wrwho` → `wrangler whoami`

## Everyday use cases

- Run Workers locally: `wrangler dev`
- Deploy Workers: `wrangler deploy`
- Tail logs: `wrangler tail`
- Manage KV namespaces: `wrangler kv`
- Work with Pages projects: `wrangler pages project list`, `wrangler pages deploy`, `wrangler pages publish`
- Clean up Pages deployments: `wrangler pages deployment delete`

## Recent updates (as of 2026-02-11)

- `wrangler@4.64.0`: added `wrangler pages deployment delete` (with `--force`) and `wrangler pages project list --json` for scripting.
- `wrangler@4.64.0`: added `WRANGLER_COMMAND` env var for custom build commands and improved debug logs for Pages deploy git detection.