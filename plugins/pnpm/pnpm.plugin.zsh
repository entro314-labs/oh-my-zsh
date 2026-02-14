# Aliases
alias pn='pnpm'
alias pna='pnpm add'
alias pnad='pnpm add -D'
alias pnd='pnpm dev'
alias pnb='pnpm build'
alias pni='pnpm install'
alias pnl='pnpm list --depth 0'
alias pnp='pnpm publish'
alias pnpr='pnpm prune'
alias pnr='pnpm run'
alias pns='pnpm start'
alias pnt='pnpm test'
alias pnu='pnpm update'
alias pnx='pnpm exec'
alias pndlx='pnpm dlx'

# Return immediately if pnpm is not found
if (( ! $+commands[pnpm] )); then
  return
fi

# If the completion file doesn't exist yet, we need to autoload it and
# bind it to `pnpm`. Otherwise, compinit will have already done that.
if [[ ! -f "$ZSH_CACHE_DIR/completions/_pnpm" ]]; then
  typeset -g -A _comps
  autoload -Uz _pnpm
  _comps[pnpm]=_pnpm
fi

pnpm completion zsh >| "$ZSH_CACHE_DIR/completions/_pnpm" &|