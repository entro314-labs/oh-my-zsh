# Aliases
alias alac='alacritty'

_omz_alacritty_config_path() {
  local -a candidates
  candidates=(
    "${XDG_CONFIG_HOME:-$HOME/.config}/alacritty/alacritty.toml"
    "${XDG_CONFIG_HOME:-$HOME/.config}/alacritty/alacritty.yml"
    "${XDG_CONFIG_HOME:-$HOME/.config}/alacritty/alacritty.yaml"
  )

  local path
  for path in $candidates; do
    [[ -f "$path" ]] && { echo "$path"; return 0; }
  done

  echo "${candidates[1]}"
}

_omz_alacritty_edit_config() {
  local cfg
  cfg="$(_omz_alacritty_config_path)"

  local editor="${VISUAL:-${EDITOR:-}}"
  if [[ -n "$editor" ]]; then
    command ${=editor} "$cfg"
  else
    open_command "$cfg"
  fi
}

alias alcfg='_omz_alacritty_edit_config'
alias alcfgpath='_omz_alacritty_config_path'