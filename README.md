# backups

English | [简体中文](./README.zh-CN.md)

Personal macOS configuration backups for restoring terminal, input method, keyboard, and Antigravity theme settings after switching Macs or reinstalling macOS.

## Contents

| Config | Path | Description |
| --- | --- | --- |
| Homebrew | [`homebrew/`](./homebrew/) · [Guide](./homebrew/README.en.md) | Package list, purposes and selective restore |
| Zsh | [`.zprofile`](./.zprofile) · [`.zshrc`](./.zshrc) | Oh My Zsh configuration with the `apple` theme |
| Fcitx5 macOS | [`fcitx5-macos/`](./fcitx5-macos/) · [Guide](./fcitx5-macos/README.en.md) | Input order, candidate theme, Rime patches and two update scripts |
| Antigravity Theme | [`hakimi-starlight-theme/`](./hakimi-starlight-theme/) · [Guide](./hakimi-starlight-theme/README.en.md) | Official Google Antigravity `/theme` plugin (Hakimi Starlight dark + light modes and animated star-orbit SVGs) |
| NuPhy Halo75 V2 | [`nuphy-halo75-v2/`](./nuphy-halo75-v2/) · [Guide](./nuphy-halo75-v2/README.en.md) | Mac VIA layout, original backup, and Fn shortcuts |

## Restore

### NuPhy Halo75 V2

If Fn shortcuts still trigger Mac actions after switching to Windows, press **Fn + Esc** once while in Windows mode. [Recovery details](./nuphy-halo75-v2/README.en.md#restore-fn-shortcuts-on-windows)

### Homebrew

Review the [package list and restore steps](./homebrew/README.en.md) and keep the tools you need. Third-party sources are disabled by default.

### Zsh

1. Install Oh My Zsh. Optionally install `zsh-autosuggestions`, `zsh-completions` and `zsh-syntax-highlighting` under `~/.oh-my-zsh/custom/plugins/`. Missing plugins are skipped.
2. Save your existing files. Merge the root `.zprofile` and `.zshrc` into their counterparts in your home directory. Keep any local tool initialization you need. The public templates omit machine-specific Java, database and version manager paths.
3. Open a new login shell and check the theme, completions and `brew --version`.

### Fcitx5 macOS

Follow the [settings and update guide](./fcitx5-macos/README.en.md) to restore the input order and theme. Merge the Rime patches you use. Personal dictionaries stay local.

### Antigravity Theme

Copy [`hakimi-starlight-theme/`](./hakimi-starlight-theme/) to `~/.gemini/config/plugins/hakimi-starlight-theme/`, then enable **Hakimi Starlight** from **Plugins** or **Settings > Appearance > Preset**. See the [theme guide](./hakimi-starlight-theme/README.en.md) for details.
