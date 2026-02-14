#!/usr/bin/env zsh

set -eu
setopt pipefail

if [[ -z "${ZSH_VERSION:-}" ]]; then
  exec zsh "$0" "$@"
fi

case "$ZSH_EVAL_CONTEXT" in
  *:file)
    echo "error: this script should not be sourced" >&2
    return 1
    ;;
esac

SCRIPT_DIR="${0:A:h}"
FORK_ROOT="${SCRIPT_DIR:h}"

SOURCE_PLUGINS_DIR="${SOURCE_PLUGINS_DIR:-$FORK_ROOT/plugins}"
TARGET_OMZ=""
ZSHRC_PATH=""
DRY_RUN=0
UPDATE_ZSHRC=0
NO_BACKUP=0

timestamp() {
  date +"%Y%m%d-%H%M%S"
}

usage() {
  cat <<'EOF'
Sync new/modified plugins from this fork into an existing Oh My Zsh installation.

Usage:
  zsh tools/sync-fork-plugins.sh [options]

Options:
  --target <path>          Target Oh My Zsh installation path.
  --source-plugins <path>  Source plugins path (default: <fork>/plugins).
  --zshrc <path>           Path to .zshrc (used with --update-zshrc).
  --update-zshrc           Automatically add synced plugin names to plugins=(...).
  --dry-run                Show what would change without copying files.
  --no-backup              Skip backups before overwriting modified plugins.
  -h, --help               Show this help.

Examples:
  zsh tools/sync-fork-plugins.sh
  zsh tools/sync-fork-plugins.sh --target "$HOME/.oh-my-zsh" --dry-run
  zsh tools/sync-fork-plugins.sh --update-zshrc
EOF
}

log() {
  print -r -- "$*"
}

die() {
  print -r -- "error: $*" >&2
  exit 1
}

command_exists() {
  command -v "$1" >/dev/null 2>&1
}

contains_item() {
  local needle=$1
  shift
  local item
  for item in "$@"; do
    [[ "$item" == "$needle" ]] && return 0
  done
  return 1
}

expand_common_vars() {
  local path="$1"
  local zdotdir="${ZDOTDIR:-$HOME}"

  path="${path/#\~/$HOME}"
  path="${path/#\$HOME/$HOME}"
  path="${path/#\$\{HOME\}/$HOME}"
  path="${path/#\$ZDOTDIR/$zdotdir}"
  path="${path/#\$\{ZDOTDIR\}/$zdotdir}"
  path="${path%/}"

  print -r -- "$path"
}

is_omz_install() {
  local candidate="$1"
  [[ -n "$candidate" ]] || return 1
  [[ -d "$candidate" ]] || return 1
  [[ -f "$candidate/oh-my-zsh.sh" ]] || return 1
  [[ -d "$candidate/plugins" ]] || return 1
}

extract_zsh_path_from_zshrc() {
  local file="$1"
  [[ -r "$file" ]] || return 0

  sed -nE '/^[[:space:]]*#/d;s/^[[:space:]]*(export[[:space:]]+)?ZSH[[:space:]]*=[[:space:]]*["'"'"']?([^"'"'"'[:space:]]+)["'"'"']?.*/\2/p' "$file" | head -n 1
}

pick_target_install() {
  local -a candidates=()
  local -a valid=()
  local candidate

  add_candidate() {
    local raw="$1"
    [[ -n "$raw" ]] || return
    local expanded
    expanded="$(expand_common_vars "$raw")"
    [[ -n "$expanded" ]] || return
    contains_item "$expanded" "${candidates[@]}" || candidates+=("$expanded")
  }

  [[ -n "${ZSH:-}" ]] && add_candidate "$ZSH"

  local default_zshrc="${ZDOTDIR:-$HOME}/.zshrc"
  local parsed="$(extract_zsh_path_from_zshrc "$default_zshrc")"
  [[ -n "$parsed" ]] && add_candidate "$parsed"

  if [[ "$default_zshrc" != "$HOME/.zshrc" ]]; then
    parsed="$(extract_zsh_path_from_zshrc "$HOME/.zshrc")"
    [[ -n "$parsed" ]] && add_candidate "$parsed"
  fi

  add_candidate "$HOME/.oh-my-zsh"
  add_candidate "$HOME/.config/oh-my-zsh"
  add_candidate "${ZDOTDIR:-$HOME}/ohmyzsh"

  for candidate in "${candidates[@]}"; do
    if is_omz_install "$candidate"; then
      contains_item "$candidate" "${valid[@]}" || valid+=("$candidate")
    fi
  done

  if (( ${#valid[@]} == 0 )); then
    if command_exists find; then
      while IFS= read -r discovered; do
        candidate="${discovered%/oh-my-zsh.sh}"
        if is_omz_install "$candidate"; then
          contains_item "$candidate" "${valid[@]}" || valid+=("$candidate")
        fi
      done < <(find "$HOME" -maxdepth 4 -type f -name oh-my-zsh.sh 2>/dev/null || true)
    fi
  fi

  if (( ${#valid[@]} == 0 )); then
    die "could not detect an Oh My Zsh installation automatically. Use --target <path>."
  fi

  if (( ${#valid[@]} == 1 )); then
    print -r -- "$valid[1]"
    return
  fi

  if [[ ! -t 0 ]]; then
    die "multiple Oh My Zsh installations detected; rerun with --target <path>."
  fi

  log "Detected multiple Oh My Zsh installations:"
  local i=1
  for candidate in "${valid[@]}"; do
    log "  [$i] $candidate"
    ((i++))
  done

  printf 'Select a target installation [1-%s]: ' "${#valid[@]}"
  local selection
  read -r selection

  [[ "$selection" == <-> ]] || die "invalid selection '$selection'."
  (( selection >= 1 && selection <= ${#valid[@]} )) || die "selection out of range."

  print -r -- "$valid[$selection]"
}

dirs_differ() {
  local left="$1"
  local right="$2"
  ! diff -qr "$left" "$right" >/dev/null 2>&1
}

extract_plugins_words() {
  local file="$1"
  [[ -r "$file" ]] || return 0

  awk '
    BEGIN { inside = 0; content = "" }
    {
      if (!inside) {
        if ($0 ~ /^[[:space:]]*#/) next
        if ($0 ~ /^[[:space:]]*plugins[[:space:]]*=\(/) {
          inside = 1
          content = $0
          if ($0 ~ /\)/) {
            inside = 0
            print content
            exit
          }
        }
      } else {
        content = content " " $0
        if ($0 ~ /\)/) {
          inside = 0
          print content
          exit
        }
      }
    }
  ' "$file" | sed -E 's/^[[:space:]]*plugins[[:space:]]*=\(//;s/\).*$//;s/#.*$//;s/["'"'"']//g;s/[[:space:]]+/ /g;s/^ //;s/ $//'
}

update_zshrc_plugin_list() {
  local zshrc_file="$1"
  shift
  local -a synced_plugins=("$@")

  [[ -f "$zshrc_file" ]] || die "cannot update zshrc; file not found: $zshrc_file"

  local existing_raw
  existing_raw="$(extract_plugins_words "$zshrc_file")"

  local -a merged=()
  local plugin
  for plugin in ${(z)existing_raw} "${synced_plugins[@]}"; do
    [[ -n "$plugin" ]] || continue
    contains_item "$plugin" "${merged[@]}" || merged+=("$plugin")
  done

  local replacement_file output_file backup_file
  replacement_file="$(mktemp)"
  output_file="$(mktemp)"

  {
    print -r -- 'plugins=('
    for plugin in "${merged[@]}"; do
      print -r -- "  $plugin"
    done
    print -r -- ')'
  } >"$replacement_file"

  awk -v replacement_file="$replacement_file" '
    BEGIN {
      while ((getline line < replacement_file) > 0) {
        replacement = replacement line "\n"
      }
      close(replacement_file)
      in_plugins = 0
      replaced = 0
    }
    {
      if (!replaced && !in_plugins && $0 ~ /^[[:space:]]*plugins[[:space:]]*=\(/) {
        printf "%s", replacement
        in_plugins = 1
        if ($0 ~ /\)/) {
          in_plugins = 0
          replaced = 1
        }
        next
      }

      if (in_plugins) {
        if ($0 ~ /\)/) {
          in_plugins = 0
          replaced = 1
        }
        next
      }

      print $0
    }
    END {
      if (!replaced) {
        print ""
        printf "%s", replacement
      }
    }
  ' "$zshrc_file" >"$output_file"

  backup_file="$zshrc_file.$(timestamp).omz-plugin-sync.bak"
  cp "$zshrc_file" "$backup_file"
  cat "$output_file" >"$zshrc_file"
  rm -f "$replacement_file" "$output_file"

  log "Updated $zshrc_file (backup: $backup_file)"
}

while (( $# > 0 )); do
  case "$1" in
    --target)
      (( $# >= 2 )) || die "missing value for --target"
      TARGET_OMZ="$2"
      shift 2
      ;;
    --source-plugins)
      (( $# >= 2 )) || die "missing value for --source-plugins"
      SOURCE_PLUGINS_DIR="$2"
      shift 2
      ;;
    --zshrc)
      (( $# >= 2 )) || die "missing value for --zshrc"
      ZSHRC_PATH="$2"
      shift 2
      ;;
    --update-zshrc)
      UPDATE_ZSHRC=1
      shift
      ;;
    --dry-run)
      DRY_RUN=1
      shift
      ;;
    --no-backup)
      NO_BACKUP=1
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      die "unknown argument: $1"
      ;;
  esac
done

command_exists diff || die "diff is required"

SOURCE_PLUGINS_DIR="$(expand_common_vars "$SOURCE_PLUGINS_DIR")"
[[ -d "$SOURCE_PLUGINS_DIR" ]] || die "source plugins directory not found: $SOURCE_PLUGINS_DIR"

if [[ -n "$TARGET_OMZ" ]]; then
  TARGET_OMZ="$(expand_common_vars "$TARGET_OMZ")"
else
  TARGET_OMZ="$(pick_target_install)"
fi

is_omz_install "$TARGET_OMZ" || die "target is not a valid Oh My Zsh installation: $TARGET_OMZ"

TARGET_PLUGINS_DIR="$TARGET_OMZ/plugins"
log "Source plugins: $SOURCE_PLUGINS_DIR"
log "Target Oh My Zsh: $TARGET_OMZ"

backup_root="$HOME/.oh-my-zsh-plugin-sync-backups/$(timestamp)"

typeset -a new_plugins=()
typeset -a updated_plugins=()
typeset -a synced_plugins=()

local_source_glob=("$SOURCE_PLUGINS_DIR"/*(/N))
for source_plugin in "${local_source_glob[@]}"; do
  plugin_name="${source_plugin:t}"
  target_plugin="$TARGET_PLUGINS_DIR/$plugin_name"

  sync_reason=""
  if [[ ! -d "$target_plugin" ]]; then
    sync_reason="new"
    new_plugins+=("$plugin_name")
  elif dirs_differ "$source_plugin" "$target_plugin"; then
    sync_reason="modified"
    updated_plugins+=("$plugin_name")
  fi

  [[ -n "$sync_reason" ]] || continue

  synced_plugins+=("$plugin_name")
  log "[$sync_reason] $plugin_name"

  if (( DRY_RUN )); then
    continue
  fi

  if [[ -d "$target_plugin" && $NO_BACKUP -ne 1 ]]; then
    mkdir -p "$backup_root/plugins"
    cp -R "$target_plugin" "$backup_root/plugins/"
  fi

  rm -rf -- "$target_plugin"
  cp -R "$source_plugin" "$TARGET_PLUGINS_DIR/"
done

if (( ${#synced_plugins[@]} == 0 )); then
  log "No plugin changes detected between source and target."
  exit 0
fi

log ""
log "Synced plugins: ${#synced_plugins[@]} (new: ${#new_plugins[@]}, modified: ${#updated_plugins[@]})"

if (( DRY_RUN == 0 && NO_BACKUP == 0 )) && [[ -d "$backup_root" ]]; then
  log "Backup created at: $backup_root"
fi

if (( UPDATE_ZSHRC )); then
  if (( DRY_RUN )); then
    log ""
    log "Dry run: skipping .zshrc update (--update-zshrc)."
  else
    if [[ -z "$ZSHRC_PATH" ]]; then
      default_zshrc="${ZDOTDIR:-$HOME}/.zshrc"
      if [[ -f "$default_zshrc" ]]; then
        ZSHRC_PATH="$default_zshrc"
      elif [[ -f "$HOME/.zshrc" ]]; then
        ZSHRC_PATH="$HOME/.zshrc"
      fi
    fi

    [[ -n "$ZSHRC_PATH" ]] || die "--update-zshrc requires a readable .zshrc (set with --zshrc)."
    ZSHRC_PATH="$(expand_common_vars "$ZSHRC_PATH")"
    update_zshrc_plugin_list "$ZSHRC_PATH" "${synced_plugins[@]}"
  fi
else
  log ""
  log "Enable the synced plugins in your .zshrc by adding this before: source \$ZSH/oh-my-zsh.sh"
  log ""
  log "plugins+=("
  for plugin_name in "${synced_plugins[@]}"; do
    log "  $plugin_name"
  done
  log ")"
fi

log ""
if (( DRY_RUN )); then
  log "Dry run complete."
else
  log "Plugin sync complete. Restart your shell or run: exec zsh"
fi