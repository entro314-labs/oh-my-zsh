# Aliases
alias pret='prettier'
alias pretw='prettier --write'
alias pretc='prettier --check'

if (( ! $+commands[prettier] )); then
  return
fi