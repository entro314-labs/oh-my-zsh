# webpack

This plugin adds aliases for webpack.

To use it, add `webpack` to the plugins array in your zshrc file:

```zsh
plugins=(... webpack)
```

## Aliases

- `wp` → `webpack`
- `wpc` → `webpack --config`
- `wpd` → `webpack --mode development`
- `wpp` → `webpack --mode production`
- `wpr` → `webpack --profile --json`
- `wpw` → `webpack --watch`

## Everyday use cases

- Build with the default config: `webpack`
- Run a development build: `webpack --mode development`
- Run a production build: `webpack --mode production`
- Use a custom config file: `webpack --config webpack.prod.js`
- Generate stats for bundle analysis: `webpack --profile --json`
- Rebuild on file changes: `webpack --watch`

## Recent updates (as of 2026-02-11)

- `webpack@5.105.1`: Windows cache key and filename sanitization for VirtualUrlPlugin.
- `webpack@5.105.1`: restored `require("node:...")` compatibility for module exports.
- `webpack@5.105.1`: skip guard collection when exports-presence mode is disabled to improve parsing performance.