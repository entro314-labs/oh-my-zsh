# Aliases
typeset -g _omz_tauri_cmd
if (( $+commands[tauri] )); then
  _omz_tauri_cmd='tauri'
elif (( $+commands[cargo] )); then
  _omz_tauri_cmd='cargo tauri'
fi

if [[ -n "$_omz_tauri_cmd" ]]; then
  alias trd="${_omz_tauri_cmd} dev"
  alias trb="${_omz_tauri_cmd} build"
fi

if [[ "$_omz_tauri_cmd" == 'tauri' ]]; then
  if [[ ! -f "$ZSH_CACHE_DIR/completions/_tauri" ]]; then
    autoload -Uz _tauri
    typeset -g -A _comps
    _comps[tauri]=_tauri
  fi

  tauri completions zsh >| "$ZSH_CACHE_DIR/completions/_tauri" &|
fi

unset _omz_tauri_cmd