# NuPhy Halo75 V2 · Mac shortcuts

[简体中文](./README.md) | English

Set the side switch to **Mac**. Fn refers to the physical Fn key on the right side of the keyboard.

| Shortcut | Action |
|---|---|
| Fn + Esc | Toggle between media keys and standard F1–F12 keys |
| Fn + F1–F12 | Use the other set of functions while holding Fn |
| Fn + Space | Send Mac Globe. The action depends on macOS and the firmware. |
| Insert / Delete | Keep their original functions |
| Screenshot / Fn + Screenshot | Capture a selection (⌘⇧4) / the entire screen (⌘⇧3) |
| Fn + 1 / 2 / 3 / 4 | Select Bluetooth slot 1 / 2 / 3 or the 2.4 GHz receiver |
| Fn + Backslash | Show battery level |
| Fn + ↑ / ↓ | Increase / decrease backlight brightness |
| Fn + ← / → | Cycle backlight effects / hues |
| Fn + comma / period | Decrease / increase backlight effect speed |
| Hold Fn + M, then use the arrows, comma, or period | Adjust the side lights with the same controls as the backlight |
| Fn + Y / U / I | Decrease / show / increase press debounce (5 ms at backup) |
| Fn + H / J / K | Decrease / show / increase release debounce (6 ms at backup) |
| Fn + A / S / D | Decrease / show / increase the sleep timeout |
| Fn + O / P / right bracket | Toggle deep sleep / USB sleep / automatic sleep |
| Fn + left bracket | Reset the device. Avoid pressing or holding this combination accidentally. |

The media row keeps the original mappings. VIA shows F1 and F2 as Scroll Lock and Pause. Brightness control still needs physical testing. F3–F6 trigger Mission Control, ⌘Space, dictation, and Do Not Disturb. F7–F9 control previous track, play/pause, and next track. F10–F12 control mute, volume down, and volume up. The action for ⌘Space follows your Mac’s shortcut settings.

## Restore a layout

1. Connect the Halo75 V2 over USB and authorize it in [VIA](https://www.usevia.app/). Save your current layout first. Loading a layout overwrites key assignments and macros.
2. Check that the firmware supports eight layers and uses matching custom keycodes. If VIA needs a keyboard definition, import the matching file under **Design**. This setup used [NuPhy.Halo75v2.via3.json from Ryo 1.1.4](https://github.com/ryodeushii/qmk-firmware/releases/download/ryo-1.1.4/NuPhy.Halo75v2.via3.json).
3. Under **Configure → Save + Load → Load**, choose [Halo75-Mac.json](./Halo75-Mac.json) for the customized layout or [Halo75-original.json](./Halo75-original.json) to restore the previous layout.
4. Check **Custom Configs → Debounce** separately. The settings at backup were 5 ms for press and 6 ms for release. The layout files do not include firmware.

## Restore Fn shortcuts on Windows

If you switch to Windows while standard F keys are active on Mac, typing, Win, Alt, and F1–F12 should still work normally. Some combinations, including Fn + F1–F6 and Fn + Space, may still trigger Mac actions.

**Leave the switch on Windows, hold Fn, tap Esc once, then release Fn.** This turns off layer 5 if it was still active and restores the Windows Fn shortcuts. You can leave the switch in place without reloading VIA or flashing firmware. Skip this step if the shortcuts already work.

The side switch changes the default layer. Layer 5 can stay active, in which case Fn activates layer 6. Esc on layer 6 still maps to `TG(5)`, so you can turn layer 5 off manually. This behavior is inferred from the [Ryo 1.1.4 switch logic](https://github.com/ryodeushii/qmk-firmware/blob/ryo-1.1.4/keyboards/nuphy/halo75v2/ansi/user_kb.c) and the saved layout. It has not been tested with the physical switch.

## Layers and compatibility

- Layers 0 and 1 are the Mac base and Fn layers. Layers 2 and 3 serve Windows. Layer 4 controls the side lights. Layer 5 enables standard F keys, with layers 6 and 7 handling Fn and side lights in that mode.
- Fn + Esc uses `TG(5)` and leaves macOS preferences unchanged. In Mac mode, the media keys usually become the default again after a full power cycle.
- Both Fn layers map Mac Globe to `CUSTOM(32)`. Ryo 1.1.4 sends Consumer usage `0x029D`. Some Apple hardware Fn shortcuts may behave differently. To test it, focus a text field, press Fn + Space, and check for an input source change or the emoji panel.

The [Ryo source code](https://github.com/ryodeushii/qmk-firmware/tree/ryo-1.1.4/keyboards/nuphy/halo75v2/ansi) explains the custom keycodes. The firmware version installed on the keyboard was not independently verified.
