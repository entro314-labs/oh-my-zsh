# Aliases
alias ruf='ruff'
alias rufc='ruff check'
alias ruffix='ruff check --fix'
alias ruffmt='ruff format'

if (( ! $+commands[ruff] )); then
  return
fi

if [[ ! -f "$ZSH_CACHE_DIR/completions/_ruff" ]]; then
  autoload -Uz _ruff
  typeset -g -A _comps
  _comps[ruff]=_ruff
fi

ruff generate-shell-completion zsh >| "$ZSH_CACHE_DIR/completions/_ruff" &|