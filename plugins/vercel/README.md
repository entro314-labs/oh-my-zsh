# vercel

This plugin adds aliases for the Vercel CLI.

To use it, add `vercel` to the plugins array in your zshrc file:

```zsh
plugins=(... vercel)
```

## Aliases

- `vc` → `vercel`
- `vcd` → `vercel dev`
- `vce` → `vercel env`
- `vcer` → `vercel env run`
- `vcl` → `vercel logs`
- `vclink` → `vercel link`
- `vcp` → `vercel deploy`
- `vcpd` → `vercel deploy --prod`
- `vcpull` → `vercel pull`
- `vci` → `vercel integration`
- `vcia` → `vercel integration add`

## Everyday use cases

- Run local dev server: `vercel dev`
- Create preview/prod deployments: `vercel deploy`, `vercel deploy --prod`
- Link a local repo to a Vercel project: `vercel link`
- Pull project settings/env: `vercel pull`
- Manage env vars and run with envs: `vercel env`, `vercel env run`
- Inspect deployment logs: `vercel logs`

## Recent updates (as of 2026-02-11)

- `vercel@50.14.1`: function-level `regions` config in `vercel.json`; removed `customErrorPage` config support.
- `vercel@50.14.0`: `vercel env run` loads local `.env` files; `vercel integration add --name` and `<integration>/<product>` syntax; dev lock to prevent multiple `vercel dev` processes.