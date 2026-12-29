# backups

English | [简体中文](./README.zh-CN.md)

Personal macOS configuration backups for restoring terminal, input method, keyboard, and Antigravity theme settings after switching Macs or reinstalling macOS.

## Contents

| Config | Path | Description |
| --- | --- | --- |
| Zsh | [`.zshrc`](./.zshrc) | Oh My Zsh configuration with the `apple` theme |
| Fcitx5 macOS | [`fcitx5-macos/`](./fcitx5-macos/) · [Guide](./fcitx5-macos/README.en.md) | Horizontal candidate window theme with light/dark palettes, compact spacing, symmetric rounded corners, and companion CSS |
| Antigravity Theme | [`hakimi-starlight-theme/`](./hakimi-starlight-theme/) · [Guide](./hakimi-starlight-theme/README.en.md) | Official Google Antigravity `/theme` plugin (Hakimi Starlight dark + light modes and animated star-orbit SVGs) |
| NuPhy Halo75 V2 | [`nuphy-halo75-v2/`](./nuphy-halo75-v2/) · [Guide](./nuphy-halo75-v2/README.en.md) | Mac VIA layout, original backup, and Fn shortcuts |

## Restore

### NuPhy Halo75 V2

If Fn shortcuts still trigger Mac actions after switching to Windows, press **Fn + Esc** once while in Windows mode. [Recovery details](./nuphy-halo75-v2/README.en.md#restore-fn-shortcuts-on-windows)

### Zsh

1. Make sure Oh My Zsh is installed. The backup loads it from `~/.oh-my-zsh` by default.
2. Back up your existing `~/.zshrc`, then copy [`.zshrc`](./.zshrc) to `~/.zshrc`.
3. Open a new terminal window to confirm the theme and configuration are loaded.

### Fcitx5 macOS

Install Fcitx5 macOS first, then follow the [theme restore guide](./fcitx5-macos/README.en.md) to place `webpanel.conf` and the companion CSS. Restart Fcitx5 macOS to apply the theme.

The [Fcitx5 guide](./fcitx5-macos/README.en.md#wanxiang-full-pinyin-tone-marks) also covers the Wanxiang full-pinyin tone-display backup. Rime Ice settings and personal dictionaries are managed locally in Rime.

### Antigravity Theme

Copy [`hakimi-starlight-theme/`](./hakimi-starlight-theme/) to `~/.gemini/config/plugins/hakimi-starlight-theme/`, then enable **Hakimi Starlight** from **Plugins** or **Settings > Appearance > Preset**. See the [theme guide](./hakimi-starlight-theme/README.en.md) for details.
