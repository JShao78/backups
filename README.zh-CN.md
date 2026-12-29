# backups

[English](./README.md) | 简体中文

个人 macOS 配置备份。换电脑或重装后，可以按需恢复终端、输入法、键盘和 Antigravity 主题的设置。

## 备份内容

| 配置 | 文件 | 内容 |
| --- | --- | --- |
| Zsh | [`.zshrc`](./.zshrc) | Oh My Zsh 配置和 `apple` 终端主题 |
| 小企鹅输入法 | [`fcitx5-macos/`](./fcitx5-macos/) | 横排候选窗主题，包含浅色和深色配色、紧凑间距、对称圆角，以及配套 CSS |
| Antigravity 主题 | [`hakimi-starlight-theme/`](./hakimi-starlight-theme/) | Google Antigravity 官方 `/theme` 插件格式的哈基米深浅双模式主题与动态星轨 SVG |
| NuPhy Halo75 V2 | [`nuphy-halo75-v2/`](./nuphy-halo75-v2/) | Mac 版 VIA 布局、原始备份、Fn 快捷键与恢复步骤 |

## 恢复方式

### NuPhy Halo75 V2

切到 Windows 后，如果 Fn 组合键仍执行 Mac 功能，保持 Windows 模式，按一次 **Fn + Esc** 即可切回。[查看恢复说明](./nuphy-halo75-v2/README.md#切到-windows-后恢复-fn-功能)

### Zsh

1. 确认已安装 Oh My Zsh。备份默认从 `~/.oh-my-zsh` 加载它。
2. 备份现有的 `~/.zshrc`，再把仓库的 [`.zshrc`](./.zshrc) 复制到该位置。
3. 打开一个新的终端窗口，确认主题和配置已加载。

### 小企鹅输入法

先安装 Fcitx5 macOS，再按照[主题恢复说明](./fcitx5-macos/README.md)放置 `webpanel.conf` 和配套 CSS。恢复这两个文件后，重启小企鹅即可加载主题。

同一目录也保存了[万象全拼的声调显示配置](./fcitx5-macos/README.md#万象全拼声调显示)。雾凇配置和个人词库由本机的 Rime 管理。

### Antigravity 主题

将 [`hakimi-starlight-theme/`](./hakimi-starlight-theme/) 复制到 `~/.gemini/config/plugins/hakimi-starlight-theme/`，然后在 **Plugins** 页面或 **Settings > Appearance > Preset** 中启用 **Hakimi Starlight**。详见[主题说明](./hakimi-starlight-theme/README.md)。
