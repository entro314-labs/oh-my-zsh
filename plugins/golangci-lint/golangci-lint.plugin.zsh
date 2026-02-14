# Aliases
alias gcl='golangci-lint'
alias gclr='golangci-lint run'
alias gclf='golangci-lint run --fix'

if (( ! $+commands[golangci-lint] )); then
  return
fi

if [[ ! -f "$ZSH_CACHE_DIR/completions/_golangci-lint" ]]; then
  autoload -Uz _golangci-lint
  typeset -g -A _comps
  _comps[golangci-lint]=_golangci-lint
fi

golangci-lint completion zsh >| "$ZSH_CACHE_DIR/completions/_golangci-lint" &|