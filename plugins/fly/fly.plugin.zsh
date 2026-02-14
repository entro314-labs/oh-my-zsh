if (( $+commands[flyctl] )) && (( ! $+commands[fly] )); then
  alias fly='flyctl'
fi

# Aliases
alias flyc='fly config'
alias flyd='fly deploy'
alias flyi='fly info'
alias flyl='fly logs'
alias flym='fly machines'
alias flyr='fly regions'
alias flys='fly status'
alias flyssh='fly ssh console'