# Aliases
alias bio='biome'
alias bioc='biome check'
alias biof='biome check --apply'
alias biofmt='biome format'

if (( ! $+commands[biome] )); then
  return
fi

if [[ ! -f "$ZSH_CACHE_DIR/completions/_biome" ]]; then
  autoload -Uz _biome
  typeset -g -A _comps
  _comps[biome]=_biome
fi

biome completions zsh >| "$ZSH_CACHE_DIR/completions/_biome" &|