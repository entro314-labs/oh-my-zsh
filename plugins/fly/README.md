# fly

This plugin adds aliases for the Fly.io CLI.

To use it, add `fly` to the plugins array in your zshrc file:

```zsh
plugins=(... fly)
```

## Aliases

- `flyc` → `fly config`
- `flyd` → `fly deploy`
- `flyi` → `fly info`
- `flyl` → `fly logs`
- `flym` → `fly machines`
- `flyr` → `fly regions`
- `flys` → `fly status`
- `flyssh` → `fly ssh console`

## Everyday use cases

- Deploy current app: `fly deploy`
- Check app status and info: `fly status`, `fly info`
- Inspect logs: `fly logs`
- Work with Machines: `fly machines`
- Region discovery and placement: `fly regions`
- SSH into a running instance: `fly ssh console`

## Recent updates (as of 2026-02-11)

- `v0.4.9`: added `--swap-size` flag for Machines operations.
- `v0.4.8`: added `--rootfs-persist` and `--rootfs-size` flags for Machines.