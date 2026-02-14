# capacitor

This plugin adds aliases for Capacitor.

To use it, add `capacitor` to the plugins array in your zshrc file:

```zsh
plugins=(... capacitor)
```

## Aliases

- `capa` → `cap add`
- `capc` → `cap copy`
- `capl` → `cap ls`
- `capo` → `cap open`
- `capr` → `cap run`
- `caps` → `cap sync`
- `capu` → `cap update`

## Everyday use cases

- Add a native platform: `cap add ios`, `cap add android`
- Sync web assets and plugins: `cap sync`
- Copy web assets only: `cap copy`
- Open the native IDE project: `cap open ios`, `cap open android`
- Run on a device or emulator: `cap run ios`, `cap run android`
- Update native dependencies: `cap update`

## Recent updates (as of 2026-02-11)

- `capacitor@8.0.2`: Android fix for AGP 9.0 removing `proguard-android.txt` support.
- `capacitor@8.0.2`: CLI tar package update and SystemBars option handling improvements.
- `capacitor@8.0.2`: SystemBars style fixes for configuration changes, background color, and fixed WebView margins.