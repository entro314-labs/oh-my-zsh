# Aliases
alias wz='wezterm'

_omz_wezterm_config_path() {
  local -a candidates
  candidates=(
    "${XDG_CONFIG_HOME:-$HOME/.config}/wezterm/wezterm.lua"
    "$HOME/.wezterm.lua"
  )

  local path
  for path in $candidates; do
    [[ -f "$path" ]] && { echo "$path"; return 0; }
  done

  echo "${candidates[1]}"
}

_omz_wezterm_edit_config() {
  local cfg
  cfg="$(_omz_wezterm_config_path)"

  local editor="${VISUAL:-${EDITOR:-}}"
  if [[ -n "$editor" ]]; then
    command ${=editor} "$cfg"
  else
    open_command "$cfg"
  fi
}

alias wzcfg='_omz_wezterm_edit_config'
alias wzcfgpath='_omz_wezterm_config_path'