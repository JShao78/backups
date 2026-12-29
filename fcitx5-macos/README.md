# 小企鹅输入法候选窗主题

简体中文 | [English](./README.en.md)

备份小企鹅 Fcitx5 macOS 的横排候选窗样式，包括浅色和深色配色、紧凑间距、对称圆角，以及配套的高亮圆角。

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
