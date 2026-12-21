# Task #r4w

Imported from Completed

- [x] **R4 — website evaluation + improvements** - `C:\Users\hey\git\desktop-goose-site`; committed the live-release layer first, then full elevation; deployed live to https://thegoose.app (done 2026-07-08; commit d6ebbc1) #r4w
  - [x] Real-renderer site assets: `render_rig_scaled` + preview `frames` mode (commit d4d561a); 12-frame walk spritesheet + 4 large poses copied to site `public/assets/goose/`.
  - [x] R4.0 commit uncommitted `src/main.jsx` + `src/styles.css` live-release layer as-is (commit 6592a16).
  - [x] Split `createRoot` into entry module (restore Fast Refresh) (commit fdb5251).
  - [x] Usage table: install/uninstall/setup/reload + global flags; OG/SEO meta; honk300 favicon + OG image (commit 9c1be9c).
  - [x] Design refinement pass: typographic scale, spacing system, alignment, breakpoints, state consistency (commit 63acc51).
  - [x] R4b elevation (Fable hands-on): accurate hero from real walk frames, OS-aware download surfacing, Corporate-MSI-first Windows ordering, macOS column live (v0.2.0), micro-interactions, thegoose.app domain meta (commit d6ebbc1).
    > Done 2026-07-08 hands-on (spend limit blocked the delegated subagent). Hero now animates the real 12-frame sprite sheet; OS detect reorders columns + adapts hero CTA; Windows leads with per-user Corporate MSI then global; macOS live with universal2 DMG + apple-darwin tarballs; honk easter egg, scroll bar, magnetic CTA, typewriter terminal. `npm run build` clean, no console errors, verified in Chrome at desktop + 390px mobile.
  - [x] Vercel deploy verify: d6ebbc1 built and live at https://thegoose.app (walking-goose sprite + OS badge + v0.2.0 confirmed serving in prod).
