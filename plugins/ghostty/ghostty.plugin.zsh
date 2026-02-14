# Aliases
alias gty='ghostty'

_omz_ghostty_config_path() {
  local -a candidates
  candidates=(
    "${XDG_CONFIG_HOME:-$HOME/.config}/ghostty/config"
    "$HOME/.ghostty"
  )

  local path
  for path in $candidates; do
    [[ -f "$path" ]] && { echo "$path"; return 0; }
  done

  echo "${candidates[1]}"
}

_omz_ghostty_edit_config() {
  local cfg
  cfg="$(_omz_ghostty_config_path)"

  local editor="${VISUAL:-${EDITOR:-}}"
  if [[ -n "$editor" ]]; then
    command ${=editor} "$cfg"
  else
    open_command "$cfg"
  fi
}

alias gtycfg='_omz_ghostty_edit_config'
alias gtycfgpath='_omz_ghostty_config_path'