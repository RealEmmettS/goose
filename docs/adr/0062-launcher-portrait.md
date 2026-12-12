# 0062 — Close-up launcher portrait and transparent menu artwork

## Decision

The Dock screenshot showed a small full-body goose on an automatic grey tile. The first glossy portrait felt too artificial in review. Use a hand-drawn vector profile holding a mouse pointer against a deep green background for Finder, the Dock, Windows application resources and Linux desktop launchers. The pointer references the desktop interaction even when pointer control is disabled. Keep the platform-specific small controls recognizable.

This updates the launcher and tray artwork relationship in ADR 0054. The macOS menu item continues to use the transparent full-body image as a template. The Linux StatusNotifier retains the same full-color silhouette. Windows uses its small native application resource for the notification area. The status item names, actions, permissions and installation ownership stay unchanged.

Build seven Mac representations from the 1024-pixel portrait. On macOS 27.2.1, NSWorkspace drew a second gray tile around dedicated 16 and 32 pixel representations. With a 64-pixel minimum it drew the same single tile at 16, 24, 32, 48, 64, 128 and 256 pixels. Always use a fresh iconset directory to exclude stale sizes. A bundled settings window leaves the Dock icon to the sealed application bundle even if the working directory contains another icon. Linux uses the 512-pixel export for shell, source and Debian installs. Windows uses seven embedded icon sizes in the launcher, controls and installers. The website keeps its approved artwork and the desktop character keeps its procedural model.

## Verification

Check the mask, resolution, and visible area of both PNGs. Decode the packaged ICNS with AppKit and verify the Mac status template separately. Check the ICO directory and retain the existing MSI, Linux package and installation comparisons. See [artwork sources](../../Assets/UI/README.md) for the export command.
