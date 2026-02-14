# Aliases
alias nv='nvim'

_omz_neovim_config_path() {
  local -a candidates
  candidates=(
    "${XDG_CONFIG_HOME:-$HOME/.config}/nvim/init.lua"
    "${XDG_CONFIG_HOME:-$HOME/.config}/nvim/init.vim"
    "$HOME/.nvimrc"
  )

  local path
  for path in $candidates; do
    [[ -f "$path" ]] && { echo "$path"; return 0; }
  done

  echo "${candidates[1]}"
}

_omz_neovim_edit_config() {
  local cfg
  cfg="$(_omz_neovim_config_path)"

  local editor="${VISUAL:-${EDITOR:-}}"
  if [[ -n "$editor" ]]; then
    command ${=editor} "$cfg"
  else
    open_command "$cfg"
  fi
}

alias nvcfg='_omz_neovim_edit_config'
alias nvcfgpath='_omz_neovim_config_path'