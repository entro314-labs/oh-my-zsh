# Aliases
alias cg='cargo'
alias cga='cargo add'
alias cgb='cargo build'
alias cgbr='cargo build --release'
alias cgc='cargo check'
alias cgd='cargo doc'
alias cgf='cargo fmt'
alias cgi='cargo init'
alias cgl='cargo clippy'
alias cgn='cargo new'
alias cgp='cargo publish'
alias cgr='cargo run'
alias cgrr='cargo run --release'
alias cgrm='cargo remove'
alias cgt='cargo test'
alias cgu='cargo update'

alias ru='rustup'
alias ruc='rustup component'
alias ruca='rustup component add'
alias rucr='rustup component remove'
alias rut='rustup target'
alias ruta='rustup target add'
alias rutr='rustup target remove'
alias ruu='rustup update'
alias ruv='rustup --version'

if ! (( $+commands[rustup] && $+commands[cargo] )); then
  return
fi

# If the completion file doesn't exist yet, we need to autoload it and
# bind it to `cargo`. Otherwise, compinit will have already done that
if [[ ! -f "$ZSH_CACHE_DIR/completions/_cargo" ]]; then
  autoload -Uz _cargo
  typeset -g -A _comps
  _comps[cargo]=_cargo
fi

# If the completion file doesn't exist yet, we need to autoload it and
# bind it to `rustup`. Otherwise, compinit will have already done that
if [[ ! -f "$ZSH_CACHE_DIR/completions/_rustup" ]]; then
  autoload -Uz _rustup
  typeset -g -A _comps
  _comps[rustup]=_rustup
fi

# Generate completion files in the background
rustup completions zsh >| "$ZSH_CACHE_DIR/completions/_rustup" &|
cat >| "$ZSH_CACHE_DIR/completions/_cargo" <<'EOF'
#compdef cargo
source "$(rustup run ${${(z)$(rustup default)}[1]} rustc --print sysroot)"/share/zsh/site-functions/_cargo
EOF
