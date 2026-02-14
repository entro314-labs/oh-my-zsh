_omz_vim_config_path() {
  local -a candidates
  candidates=(
    "${XDG_CONFIG_HOME:-$HOME/.config}/vim/vimrc"
    "$HOME/.vimrc"
  )

  local path
  for path in $candidates; do
    [[ -f "$path" ]] && { echo "$path"; return 0; }
  done

  echo "${candidates[1]}"
}

_omz_vim_edit_config() {
  local cfg
  cfg="$(_omz_vim_config_path)"

  local editor="${VISUAL:-${EDITOR:-}}"
  if [[ -n "$editor" ]]; then
    command ${=editor} "$cfg"
  else
    open_command "$cfg"
  fi
}

alias vimcfg='_omz_vim_edit_config'
alias vimcfgpath='_omz_vim_config_path'