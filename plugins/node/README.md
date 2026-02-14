# node plugin

This plugin adds `node-docs` function that opens specific section in [Node.js](https://nodejs.org)
documentation (depending on the installed version).

To use it, add `node` to the plugins array of your zshrc file:

```zsh
plugins=(... node)
```

## Usage

```zsh
# Opens https://nodejs.org/docs/v<installed-version>/api/fs.html
$ node-docs fs
# Opens https://nodejs.org/docs/v<installed-version>/api/path.html
$ node-docs path
```

## Everyday use cases

- Jump straight to a core API doc page (fs, path, http, stream): `node-docs fs`
- Open the full API index for your installed version: `node-docs`
- Quickly check version-specific doc changes by switching Node versions and re-running `node-docs`

## Recent updates (as of 2026-02-11)

- `node@25.6.1` (Current): replaced `cjs-module-lexer` with `merve` in build/deps.
- `node@25.6.1`: upgraded bundled `npm` to `11.9.0`.
- `node@25.6.1`: updated `undici` to `7.21.0`.
