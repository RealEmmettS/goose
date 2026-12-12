# Goose application and control-surface artwork

The new blue portrait was generated for Goose with OpenAI image generation. It is a launcher illustration. The desktop character and appearance preview use the procedural renderer. See [ADR 0062](../../docs/adr/0062-launcher-portrait.md).

- `settings/assets/launcher/Goose.png` is the 1024-pixel master with the native icon grid applied once. Mac packaging creates the ICNS from it before signing.
- `settings/assets/launcher/icon.png` is the 512-pixel Linux application and desktop-entry icon. The portable archive still carries the file as `icon.png`.
- `Assets/UI/honk300-app.ico` contains the Windows sizes from 16 to 256 pixels. Resource 1 serves the launcher, settings window, and notification area. The installers use the same ICO.
- `settings/assets/icon.png` is the full-body image. macOS uses its alpha as the 18-point menu template. Linux rasterizes it once for StatusNotifier with straight-alpha ARGB in network byte order.

## Rebuild the launcher sizes

Use the pinned Zig compiler and the Native SDK installed in `settings/`. Run from the repository root. This is an artwork maintenance command. Ordinary package builds use the committed assets.

```sh
sdk=settings/node_modules/@native-sdk/cli/src/primitives
zig run -O ReleaseFast --dep app_icon -Mroot=settings/scripts/launcher-icons.zig \
  --dep geometry -Mapp_icon="$sdk/canvas/app_icon.zig" -Mgeometry="$sdk/geometry/root.zig"
```

To replace the master too, append `-- /path/to/square.png` with a full-bleed source. Check the resulting portrait at small sizes before committing.

The older `honk300-status-goose.svg` and its `@2x.png` raster remain as historical source artwork. The status mark was generated with Quiver AI `arrow-1.1` on 2026-07-17 (generation `942edcac957b43dfae78cb52402faa30`) and normalized to a two-path monochrome silhouette. The previous Windows badge design remains in `honk300-app.svg`.
