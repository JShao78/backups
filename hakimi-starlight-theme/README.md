# Hakimi Starlight 主题

简体中文 | [English](./README.en.md)

Google Antigravity 官方 `/theme` 插件格式的哈基米主题备份（深色 + 浅色双模式，无 CDP 注入）。

## 文件说明

- `plugin.json`：插件清单
- `themes/hakimi-starlight-dark.json`：深色模式（`#0b1024` 夜空、`#0e142c` 侧边栏、`#151e3d` 实色卡片/输入框、`#ff85d0` 樱粉行内代码、`hakimi-home.jpg` 壁纸 + 透明星轨 SVG）
- `themes/hakimi-starlight-light.json`：浅色模式（`#f6f4ff` 浅瓷底色、`#ffffff` 实色卡片、`#c01679` 樱粉行内代码）
- `assets/`：
  - `hakimi-home.jpg`：背景图（来自开源仓库 [`hillarybeasley8876-dot/antigravity-hakimi-theme`](https://github.com/hillarybeasley8876-dot/antigravity-hakimi-theme) 的 `themes/custom/bg.jpg`）
  - `hakimi-home-light.svg`：浅色模式 Home 页渐变星轨背景
  - `hakimi-star-orbit-dark.svg` / `hakimi-star-orbit-light.svg`：全透明底的动态星轨 SVG（用于 `chatColumn` 阅读栏，避免硬边裁切）

## 恢复方式

1. 将整个 `hakimi-starlight-theme/` 目录复制到 `~/.gemini/config/plugins/hakimi-starlight-theme/`。
2. 打开 Antigravity 的 **Plugins** 页面，找到 `hakimi-starlight-theme`，在 **Themes** 下点击对应深浅卡片的 **Apply**（或前往 **Settings > Appearance > Preset** 选择 **Hakimi Starlight**）。
