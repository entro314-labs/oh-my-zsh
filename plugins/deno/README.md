# Deno Plugin

This plugin sets up completion and aliases for [Deno](https://deno.land).

## Aliases

| Alias | Full command        |
| ----- | ------------------- |
| db    | deno bundle         |
| dc    | deno compile        |
| dca   | deno cache          |
| dfmt  | deno fmt            |
| dh    | deno help           |
| dli   | deno lint           |
| drn   | deno run            |
| drA   | deno run -A         |
| drw   | deno run --watch    |
| dru   | deno run --unstable |
| dta   | deno task           |
| dts   | deno test           |
| dup   | deno upgrade        |

## Everyday use cases

- Run a script: `deno run script.ts`
- Run a task: `deno task <name>`
- Format and lint: `deno fmt`, `deno lint`
- Run tests: `deno test`
- Compile to a binary: `deno compile -o app main.ts`
- Upgrade the runtime: `deno upgrade`

## Recent updates (as of 2026-02-11)

- `deno@2.6.9`: `deno doc` now supports markdown files.
- `deno@2.6.9`: `deno upgrade` can verify zip archives against checksums and provides better error context.
- `deno@2.6.9`: CLI Windows tunnel fix and improved Node compatibility fixes in the `ext/node` layer.
