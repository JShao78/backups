# Homebrew 软件清单

简体中文 | [English](./README.en.md)

这份 [Brewfile](./Brewfile) 记录直接安装的软件。默认启用 24 个命令行包和 6 个应用，依赖由 Homebrew 解析。未锁定版本。

安装 Homebrew 后，进入此目录。先查看清单，按需注释掉不需要的行。第一条命令检查缺项，第二条安装缺少的软件。

```sh
brew bundle check --no-upgrade
brew bundle install --no-upgrade
```

| 软件 | 用途 |
|---|---|
| `git` `git-lfs` `gh` | 版本控制、大文件管理和 GitHub 命令行操作。 |
| `cmake` `gcc` | 生成构建文件，编译 C 和 C++。 |
| `maven` `node` | 分别用于 Java 项目构建和运行 JavaScript。 |
| `python@3.13` `python-tk@3.13` `python@3.14` | 两套 Python 环境。Tk 为 3.13 提供图形界面支持。 |
| `ghc` `cabal-install` | 编译 Haskell，管理项目依赖。 |
| `powershell` `android-platform-tools` | 跨平台脚本环境和 Android 设备调试工具。 |
| `ffmpeg` `quicklook-video` | 转换音视频，在 Finder 中预览视频。 |
| `graphviz` `pandoc` `poppler` | 画关系图、转换文档、提取 PDF 内容。 |
| `hf` | 在命令行管理 Hugging Face 模型和数据集。 |
| `fastfetch` `macmon` `neohtop` | 查看系统概况、芯片负载和进程资源占用。 |
| `smartmontools` `iperf3` | 检查磁盘健康状态，测量网络吞吐量。 |
| `samba` `wakeonlan` | 使用 SMB 文件共享，唤醒局域网设备。 |
| `ghostty` `cc-switch` `tinycast` | 终端、AI 编程工具配置管理和应用启动器。 |

清单末尾保留了 7 个注释项。网络诊断和归档工具按需选用。Label Studio 用于数据标注，Lyrimuse 显示桌面歌词，WeChatTweak CLI 管理微信扩展。这三项来自第三方，恢复前请核对来源。PowerShell 已用公式安装，旧版同名应用无需重复安装。
