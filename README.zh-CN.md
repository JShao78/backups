# backups

[English](./README.md) | 简体中文

个人 macOS 配置备份。换电脑或重装后，可以按需恢复终端、输入法、键盘和 Antigravity 主题的设置。

## 备份内容

| 配置 | 文件 | 内容 |
| --- | --- | --- |
| Homebrew | [`homebrew/`](./homebrew/) | 软件清单、用途和按需恢复 |
| Zsh | [`.zprofile`](./.zprofile) · [`.zshrc`](./.zshrc) | Oh My Zsh 配置和 `apple` 终端主题 |
| 小企鹅输入法 | [`fcitx5-macos/`](./fcitx5-macos/) | 输入法顺序、候选窗、Rime 补丁及两个更新脚本 |
| Antigravity 主题 | [`hakimi-starlight-theme/`](./hakimi-starlight-theme/) | Google Antigravity 官方 `/theme` 插件格式的哈基米深浅双模式主题与动态星轨 SVG |
| NuPhy Halo75 V2 | [`nuphy-halo75-v2/`](./nuphy-halo75-v2/) | Mac 版 VIA 布局、原始备份、Fn 快捷键与恢复步骤 |

## 恢复方式

### NuPhy Halo75 V2

切到 Windows 后，如果 Fn 组合键仍执行 Mac 功能，保持 Windows 模式，按一次 **Fn + Esc** 即可切回。[查看恢复说明](./nuphy-halo75-v2/README.md#切到-windows-后恢复-fn-功能)

### Homebrew

先看[软件用途和恢复步骤](./homebrew/README.md)，按需精简清单。第三方来源默认关闭。

### Zsh

1. 安装 Oh My Zsh。在 `~/.oh-my-zsh/custom/plugins/` 下按需安装 `zsh-autosuggestions`、`zsh-completions` 和 `zsh-syntax-highlighting`。缺少的插件会跳过。
2. 另存现有文件。将根目录的 `.zprofile` 和 `.zshrc` 合并到主目录下的同名文件，保留本机需要的工具初始化命令。公开模板省略了特定版本的 Java、数据库和版本管理器路径。
3. 新开登录终端，检查主题、补全和 `brew --version`。

### 小企鹅输入法

按[配置与更新说明](./fcitx5-macos/README.md)恢复输入顺序和主题，按需合并 Rime 补丁。个人词库保留在本机。

### Antigravity 主题

将 [`hakimi-starlight-theme/`](./hakimi-starlight-theme/) 复制到 `~/.gemini/config/plugins/hakimi-starlight-theme/`，然后在 **Plugins** 页面或 **Settings > Appearance > Preset** 中启用 **Hakimi Starlight**。详见[主题说明](./hakimi-starlight-theme/README.md)。
