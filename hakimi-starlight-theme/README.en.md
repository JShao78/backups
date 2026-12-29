# Hakimi Starlight theme

[简体中文](./README.md) | English

This backup includes dark and light versions of Hakimi Starlight in Google Antigravity’s official `/theme` plugin format. It runs without CDP injection.

## Files

- `plugin.json` contains the plugin manifest.
- `themes/hakimi-starlight-dark.json` sets the night sky background (`#0b1024`), sidebar (`#0e142c`), solid cards and input fields (`#151e3d`), and pink inline code (`#ff85d0`). It pairs the `hakimi-home.jpg` wallpaper with a transparent star trail SVG.
- `themes/hakimi-starlight-light.json` sets a pale porcelain background (`#f6f4ff`), solid white cards (`#ffffff`), and pink inline code (`#c01679`).
- `assets/` contains the backgrounds and animations.
  - `hakimi-home.jpg` comes from `themes/custom/bg.jpg` in [hillarybeasley8876-dot/antigravity-hakimi-theme](https://github.com/hillarybeasley8876-dot/antigravity-hakimi-theme).
  - `hakimi-home-light.svg` provides the gradient sky and star trails on the light theme’s Home page.
  - `hakimi-star-orbit-dark.svg` and `hakimi-star-orbit-light.svg` animate star trails in the `chatColumn` reading pane. Transparent backgrounds prevent hard edges at the pane boundaries.

## Restore the theme

1. Copy the entire `hakimi-starlight-theme/` directory to `~/.gemini/config/plugins/hakimi-starlight-theme/`.
2. Open **Plugins** in Antigravity and find `hakimi-starlight-theme`. Under **Themes**, click **Apply** on the dark or light card. You can also select **Hakimi Starlight** under **Settings > Appearance > Preset**.
