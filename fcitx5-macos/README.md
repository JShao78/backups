# 小企鹅输入法配置与更新

简体中文 | [English](./README.en.md)

备份小企鹅 Fcitx5 macOS 的横排候选窗样式，包括浅色和深色配色、紧凑间距、对称圆角，以及配套的高亮圆角。

## 配置与输入方案

先安装小企鹅、Rime 插件和所需方案，另存现有配置后退出小企鹅。以下路径均从本目录开始。

- 把 `config`、`profile` 和 `conf/` 内的三个文件按原结构合并到 `~/.config/fcitx5/`。默认启用 Rime，顺序为美式键盘、Rime、德语 Mac 无死键键盘。状态栏图标隐藏。
- 将 `rime/` 中适用的补丁合并到 `~/.local/share/fcitx5/rime/`。装好万象再启用 `default.custom.yaml`。雾凇和小鹤双拼补丁设置每页 7 个候选及 en/eng、in/ing 模糊音。万象每页 6 个候选，药品词库见下文。
- 按下文恢复主题后启动小企鹅，重新部署 Rime。个人短语、用户词频、同步目录和构建产物未上传。

## 更新脚本

[scripts](./scripts/) 下的脚本用于已有安装。双击前先备份本地 Rime 目录。运行需要 Git 和系统路径下的 Python 3。

- **更新万象拼音 - 小企鹅.command** 下载并校验 Base、独立词库和 LTS 模型，跳过用户词库及自定义补丁。先在本目录运行 `bash "scripts/更新万象拼音 - 小企鹅.command" --check` 可下载校验并预览变更。
- **更新雾凇拼音 - 小企鹅.command** 要求 Rime 目录已是雾凇的 Git 仓库。确认 origin 指向预期仓库后运行，脚本只允许快进到 origin/main。

两者都会在实际更新后请求重新部署。

## 恢复

1. 将 [webpanel.conf](./webpanel.conf) 放到 `~/.config/fcitx5/conf/webpanel.conf`。如果目标文件已存在，先备份它。
2. 将 [symmetric-candidate-corners.css](./symmetric-candidate-corners.css) 放到 `~/.local/share/fcitx5/www/css/symmetric-candidate-corners.css`，然后重启小企鹅。

## 万象全拼声调显示

[wanxiang.custom.yaml](./rime/wanxiang.custom.yaml) 备份了小企鹅中万象 Base 18.4.2 的自定义配置。

- 启动万象后，输入区默认显示带声调的拼音。例如打 `nihao` 时显示 `nǐ hǎo`。
- 编辑拼音时，Ctrl+S 开启声调显示。需要切换显示方式时，可以使用万象菜单里的「原编码／有声调／无声调」。
- Shift+回车原有的按键转发保留，执行后声调显示继续开启。Ctrl+回车仍用于直接上屏输入区的拼音。

恢复到同一套安装时，将备份放到 `~/.local/share/fcitx5/rime/wanxiang.custom.yaml` 后重新部署。完整备份引用共用目录里的 `wanxiang_defaults.yaml`。如果是独立安装万象，或已有自己的补丁，请把与声调相关的三项合并到现有 `patch`，并确认当前版本中 `switches` 和 `key_binder/bindings` 的对应位置。

## 万象药品词库

这份配置通过 `translator/packs` 加载官方药品名扩展词库。

1. 下载 [`yaopin.dict.yaml`](https://raw.githubusercontent.com/amzxyz/rime-wanxiang-data/20836e9d4fad502e2804e0a6b91c1072312b2bdc/dicts/yaopin.dict.yaml)，放到 `~/.local/share/fcitx5/rime/yaopin.dict.yaml`。
2. 恢复备份中的 `wanxiang.custom.yaml`，或把其中的 `translator/packs/+` 段合并到现有 `patch`，然后在小企鹅菜单选择「重新部署」。

候选窗样式和雾凇配置由各自的文件管理。个人词库保存在本机。
