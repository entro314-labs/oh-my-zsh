# Aliases
alias oxl='oxlint'
alias oxlf='oxlint --fix'

if (( ! $+commands[oxlint] )); then
  return
fi