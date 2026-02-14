# netlify

This plugin adds aliases for the Netlify CLI.

To use it, add `netlify` to the plugins array in your zshrc file:

```zsh
plugins=(... netlify)
```

## Aliases

- `ntl` → `netlify`
- `ntlb` → `netlify build`
- `ntld` → `netlify dev`
- `ntldeploy` → `netlify deploy`
- `ntlopen` → `netlify open`
- `ntlp` → `netlify deploy --prod`
- `ntls` → `netlify serve`
- `ntlstatus` → `netlify status`

## Everyday use cases

- Run local dev server: `netlify dev`
- Preview production build locally: `netlify serve`
- Build and deploy: `netlify build`, `netlify deploy`, `netlify deploy --prod`
- Open site/admin dashboard: `netlify open`
- Check status and context: `netlify status`

## Recent updates (as of 2026-02-11)

- `v23.15.0`: feature update to use site caps for AIG gating, with support added to `dev-exec` and `serve`.
- `v23.15.1`: maintenance release with dependency updates (including Express v5 upgrade).