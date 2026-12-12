# Goose application and control-surface artwork

The launcher illustration is drawn in [Goose.svg](Goose.svg). The orange bill overlaps a stolen desktop pointer. Solid shapes and a cream outline keep the pointer visible on dark and light desktops. The desktop character and appearance preview use the procedural renderer. See [ADR 0062](../../docs/adr/0062-launcher-portrait.md).

- `settings/assets/launcher/Goose.png` is the 1024-pixel master with the native icon grid applied once. Mac packaging creates the ICNS before signing. The smallest bitmap is 64 pixels so Finder can derive smaller views without a second gray frame.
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

To rebuild the master from the SVG, first render the full square without adding a mask. The following uses the same rasterizer as the checked-in export. Run from the repository root.

```sh
mkdir -p target/launcher
npm install --prefix target/launcher --no-save --no-package-lock @resvg/resvg-js@2.6.2
node -e 'const fs = require("node:fs")
const { Resvg } = require("./target/launcher/node_modules/@resvg/resvg-js")
const art = new Resvg(fs.readFileSync("Assets/UI/Goose.svg"))
fs.writeFileSync("target/launcher/Goose.png", art.render().asPng())'
```

Append `-- target/launcher/Goose.png` to the Zig command above. This applies the icon grid once and writes all three launcher files. Review the result at small sizes before committing.

The older `honk300-status-goose.svg` and its `@2x.png` raster remain as historical source artwork. The status mark was generated with Quiver AI `arrow-1.1` on 2026-07-17 (generation `942edcac957b43dfae78cb52402faa30`) and normalized to a two-path monochrome silhouette. The previous Windows badge design remains in `honk300-app.svg`.
