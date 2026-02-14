# rust

This plugin adds completion for [`rustc`](https://doc.rust-lang.org/rustc/index.html), the compiler for the Rust programming language, as well as for `rustup` and `cargo` if you have the Rust toolchain installed.

To use it, add `rust` to the plugins array in your zshrc file:

```zsh
plugins=(... rust)
```

## Aliases

- `cg` → `cargo`
- `cga` → `cargo add`
- `cgb` → `cargo build`
- `cgbr` → `cargo build --release`
- `cgc` → `cargo check`
- `cgd` → `cargo doc`
- `cgf` → `cargo fmt`
- `cgi` → `cargo init`
- `cgl` → `cargo clippy`
- `cgn` → `cargo new`
- `cgp` → `cargo publish`
- `cgr` → `cargo run`
- `cgrr` → `cargo run --release`
- `cgrm` → `cargo remove`
- `cgt` → `cargo test`
- `cgu` → `cargo update`

- `ru` → `rustup`
- `ruc` → `rustup component`
- `ruca` → `rustup component add`
- `rucr` → `rustup component remove`
- `rut` → `rustup target`
- `ruta` → `rustup target add`
- `rutr` → `rustup target remove`
- `ruu` → `rustup update`
- `ruv` → `rustup --version`

## Everyday use cases

- Check the crate: `cargo check`
- Format code: `cargo fmt`
- Lint with Clippy: `cargo clippy`
- Build a release binary: `cargo build --release`
- Generate docs: `cargo doc`

## Recent updates

- Rust release notes: https://blog.rust-lang.org/releases.html
- Cargo release notes: https://doc.rust-lang.org/cargo/CHANGELOG.html
- Rustup release notes: https://rust-lang.github.io/rustup-history/
