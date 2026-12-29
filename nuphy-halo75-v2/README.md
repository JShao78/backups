# NuPhy Halo75 V2 · Mac 快捷键

将侧面开关放在 Mac。下文 Fn 指键盘右侧的实体 Fn。

| 操作 | 功能 |
|---|---|
| Fn + Esc | 在媒体优先和 F1–F12 优先之间切换，再按一次切回 |
| Fn + F1–F12 | 临时使用另一组功能 |
| Fn + 空格 | Mac Globe，具体动作取决于 macOS 和固件 |
| Insert / Delete | 各自保持原功能 |
| 截图键 / Fn + 截图键 | ⌘⇧4 选区截图 / ⌘⇧3 全屏截图 |
| Fn + 1 / 2 / 3 / 4 | 蓝牙 1 / 2 / 3 / 2.4 GHz |
| Fn + 反斜杠 | 电量显示 |
| Fn + ↑ / ↓ | 主灯亮度加 / 减 |
| Fn + ← / → | 主灯模式 / 色相 |
| Fn + 逗号 / 句号 | 主灯速度减 / 加 |
| 按住 Fn + M，再按方向键或逗号、句号 | 调整侧灯，方向与主灯对应 |
| Fn + Y / U / I | 按下防抖减 / 显示 / 加，当前 5 ms |
| Fn + H / J / K | 松开防抖减 / 显示 / 加，当前 6 ms |
| Fn + A / S / D | 休眠时间减 / 显示 / 加 |
| Fn + O / P / 右方括号 | 深度休眠 / USB 休眠 / 自动休眠开关 |
| Fn + 左方括号 | 设备重置，避免误按或长按 |

媒体组沿用原键位。F1 和 F2 在 VIA 中是 Scroll Lock 和 Pause，实际亮度响应需实测。F3–F6 为调度中心、⌘空格、听写、勿扰，F7–F9 为上一首、播放或暂停、下一首，F10–F12 为静音、音量减、音量加。⌘空格执行 Mac 上分配给该组合的操作。

## 恢复布局

1. 用 USB 连接 Halo75 V2，在 [VIA](https://www.usevia.app/) 中授权键盘。先保存当前布局，加载会覆盖键位和宏。
2. 确认固件支持 8 层且自定义键码一致。如需手动识别键盘，在「设计」中导入与固件匹配的键盘定义。此次使用的定义来自 [Ryo 1.1.4 的 NuPhy.Halo75v2.via3.json](https://github.com/ryodeushii/qmk-firmware/releases/download/ryo-1.1.4/NuPhy.Halo75v2.via3.json)。
3. 在「配置 → 保存与加载 → 加载」中选择 [Halo75-Mac.json](./Halo75-Mac.json) 应用最终配置，或选择 [Halo75-original.json](./Halo75-original.json) 恢复本次调整前的布局。
4. 防抖参数需在 Custom Configs → Debounce 单独核对。备份时按下为 5 ms，松开为 6 ms。布局不包含固件。

## 层与兼容性

- 0、1 为 Mac 默认层与 Fn 层，2、3 为 Windows 层，4 为原侧灯层。5 为标准 F 键覆盖层，6、7 为对应的 Fn 和侧灯层。
- Fn + Esc 使用 TG(5)，不会更改系统偏好。断电后通常回到媒体优先。切换到 Windows 前先切回媒体优先，避免第 5 层继续覆盖。
- Mac Globe 在两套 Fn 层上均为 CUSTOM(32)。Ryo 1.1.4 发送 Consumer 0x029D，不能保证等同于 Apple 硬件 Fn。可在文本框中按 Fn + 空格观察输入源或表情面板的变化。

[对应的 Ryo 源码](https://github.com/ryodeushii/qmk-firmware/tree/ryo-1.1.4/keyboards/nuphy/halo75v2/ansi)用于解释自定义键，未独立确认在用固件版本。
