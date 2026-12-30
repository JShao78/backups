# Fcitx5 macOS settings and updates

[简体中文](./README.md) | English

This backup includes a horizontal candidate window with light and dark palettes, compact spacing, and matching rounded corners on the window and selection highlight.

## Settings and schemas

Install Fcitx5 macOS, the Rime add-on and the schemas you use. Save your existing settings and quit Fcitx5. Paths below are relative to this directory.

- Merge `config`, `profile` and the three files in `conf/` into `~/.config/fcitx5/`, preserving the directory structure. Rime is active by default. The order is US keyboard, Rime, German Mac keyboard without dead keys. The status icon is hidden.
- Merge the relevant patches in `rime/` into `~/.local/share/fcitx5/rime/`. Install Wanxiang before enabling `default.custom.yaml`. The Rime Ice and Flypy patches allow en/eng and in/ing variants and show seven candidates per page. Wanxiang shows six. See the medication dictionary instructions below.
- Restore the theme below, start Fcitx5 and redeploy Rime. Personal phrases, learned data, sync folders and build outputs are excluded.

## Update scripts

The [scripts](./scripts/) target existing installations. Back up your local Rime directory before double-clicking them. The pair requires Git and Python 3 at the system path.

- **更新万象拼音 - 小企鹅.command** downloads and verifies Wanxiang Base, dictionaries and the LTS model. It skips user dictionaries and custom patches. Run `bash "scripts/更新万象拼音 - 小企鹅.command" --check` here to download, verify and preview changes.
- **更新雾凇拼音 - 小企鹅.command** requires an existing Rime Ice Git checkout in the Rime directory. Verify the origin remote first. The script only allows a fast-forward from origin/main.

Both scripts request a Rime redeploy after updating.

## Restore the theme

1. Back up any existing `~/.config/fcitx5/conf/webpanel.conf`, then copy [webpanel.conf](./webpanel.conf) to that path.
2. Copy [symmetric-candidate-corners.css](./symmetric-candidate-corners.css) to `~/.local/share/fcitx5/www/css/symmetric-candidate-corners.css`. Restart Fcitx5.

## Wanxiang full pinyin tone marks

[wanxiang.custom.yaml](./rime/wanxiang.custom.yaml) contains the Fcitx5 customizations for Wanxiang Base 18.4.2.

- Wanxiang displays tone marks by default. For example, typing `nihao` shows `nǐ hǎo` in the composition area.
- While editing pinyin, press **Ctrl+S** to show tones. The Wanxiang menu offers original input (原编码), pinyin with tones (有声调), and pinyin without tones (无声调).
- **Shift+Enter** still forwards the keystroke and leaves tone marks enabled. **Ctrl+Enter** commits the pinyin directly.

For the same installation, copy the backup to `~/.local/share/fcitx5/rime/wanxiang.custom.yaml` and redeploy Rime. The full file references `wanxiang_defaults.yaml` in the shared directory. For a standalone Wanxiang installation or an existing custom patch, merge the three tone settings into your current `patch`. Check the positions of the entries in `switches` and `key_binder/bindings` for your version.

## Wanxiang medication dictionary

This configuration loads the official medication name dictionary through `translator/packs`.

1. Download [`yaopin.dict.yaml`](https://raw.githubusercontent.com/amzxyz/rime-wanxiang-data/20836e9d4fad502e2804e0a6b91c1072312b2bdc/dicts/yaopin.dict.yaml) and save it as `~/.local/share/fcitx5/rime/yaopin.dict.yaml`.
2. Restore `wanxiang.custom.yaml` or merge its `translator/packs/+` section into your existing `patch`. Select **Redeploy (重新部署)** in the Fcitx5 menu.

Separate files control the candidate window theme and Rime Ice settings. Personal dictionaries stay on the local machine.
