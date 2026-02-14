# Aliases
alias esl='eslint'
alias eslf='eslint --fix'
alias eslc='eslint --cache'

if (( ! $+commands[eslint] )); then
  return
fi