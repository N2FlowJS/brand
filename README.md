<p align="center">
  <img src="logos/n2flowjs.svg" alt="N2FlowJS" width="112" height="112" />
</p>

# N2FlowJS Brand Assets

Central repository for official **N2FlowJS** logos and icons reused across organization repositories (`nflow`, `nbase`, `nhub`, `nui`, docs, web apps, and desktop installers).

Ecosystem repos: [`nbase`](https://github.com/N2FlowJS/nbase) · [`nflow`](https://github.com/N2FlowJS/nflow) · [`nhub`](https://github.com/N2FlowJS/nhub) · [`nui`](https://github.com/N2FlowJS/nui) · [`.github`](https://github.com/N2FlowJS/.github)

### Current Ecosystem Versions

| Repository | Version | Source |
|---|---|---|
| [`nbase`](https://github.com/N2FlowJS/nbase) | `1.35.54` | `nbase/project.conf` |
| [`nflow`](https://github.com/N2FlowJS/nflow) | `2.4.35` | `nflow/project.conf` |
| [`nhub`](https://github.com/N2FlowJS/nhub) | `0.1.3` | `nhub/project.conf` |
| [`nui`](https://github.com/N2FlowJS/nui) | `0.1.1` | `nui/project.conf` |

## Master Source

- **`logos/n2flowjs.svg`** — Master vector logo on `#000000` background (single source of truth).
- **`logos/n2flowjs-transparent.svg`** — Transparent-background vector logo for light/dark themes.

## Generated Assets

| File | Size | Format | Usage |
|---|---|---|---|
| `logos/n2flowjs-512.png` | `512×512` | PNG | High-res app icons & store listings |
| `logos/n2flowjs.png` | `460×460` | PNG | GitHub organization avatar |
| `logos/n2flowjs-256.png` | `256×256` | PNG | Desktop icons, Docsify, README |
| `logos/n2flowjs-128.png` | `128×128` | PNG | Web cards, favicons |
| `logos/n2flowjs-64.png` | `64×64` | PNG | Small badges, sidebars |
| `logos/n2flowjs.ico` | `256×256` | ICO | Windows installers, EXEs, shortcuts |

### Regenerate All Formats & Sizes

```sh
sh scripts/generate.sh
```

Requires `rsvg-convert` (`librsvg2-bin`) and `ffmpeg`.

Verified against `scripts/generate.sh`: exports all six PNG/ICO files above from `logos/n2flowjs.svg` (leaving `logos/n2flowjs-transparent.svg` untouched) and runs under either `sh scripts/generate.sh` or `bash scripts/generate.sh`.

## Direct CDN / Raw URLs

```markdown
![N2FlowJS](https://raw.githubusercontent.com/N2FlowJS/brand/main/logos/n2flowjs.svg)
```

```html
<link rel="icon" type="image/svg+xml" href="https://raw.githubusercontent.com/N2FlowJS/brand/main/logos/n2flowjs.svg" />
```

## Design Token Source

The canonical UI color and typography tokens live in **`N2FlowJS/nui`** at [`include/nui_tokens.h`](https://github.com/N2FlowJS/nui/blob/main/include/nui_tokens.h) (`nui_palette_light()`, `nui_palette_dark()`, `NUI_FONT_SANS`, `NUI_FONT_MONO`, `NUI_STRIPE_NAVY_HEX`, and `NUI_STRIPE_RED_HEX`). Reference that header as the single source of truth—rather than duplicating palette values here—to keep native Win32/GTK3 Studios and web UI aligned with the brand palette across Light and Dark modes.

### Recent Shared `nui` Primitives

| Primitive | GTK3 (`include/nui_gtk3.hpp`) | Win32 (`include/nui_win32.hpp`) | Web (`web/components.js`) | React (`web/react/`) | `nui` Status |
|---|---|---|---|---|---|
| `StatusDot` | `make_status_dot()` | `draw_status_dot()` | `NUI.createStatusDot()` | `NuiStatusDot` | `0.1.1` |
| `Switch` | `make_switch()` | `draw_switch()` | `NUI.createSwitch()` | `NuiSwitch` | `0.1.1` |
| `ChipGroup` | `make_chip_group()` | `draw_chip()` | `NUI.createChipGroup()` | `NuiChipGroup` | `0.1.1` |
| `Accordion` | `make_accordion()` | `draw_accordion_header()` | `NUI.createAccordion()` | `NuiAccordion` | `0.1.1` |
| `Skeleton` | `make_skeleton_line()`, `make_skeleton_card()` | `draw_skeleton_block()`, `draw_skeleton_lines()` | `NUI.createSkeleton()` | `NuiSkeleton` | Unreleased |
| `Breadcrumbs` | `make_breadcrumbs()` | `draw_breadcrumbs()` | `NUI.createBreadcrumbs()` | `NuiBreadcrumbs` | Unreleased |
| `Stepper` | `make_stepper()` | `draw_stepper()` | — | — | Unreleased |

## `nhub` Brand & Installer Integration

`nhub` is the N2FlowJS ecosystem's **Central Updater/Launcher & SHA-256 Verifier**. When integrating brand assets into `nhub` and its installers:

- **Shared `nui` Light/Dark tokens** — Pair UI surfaces with the shared `nui` Light/Dark theme tokens and use `logos/n2flowjs-transparent.svg` (or theme-aware raster exports) so the mark stays crisp across both modes; reserve `logos/n2flowjs.svg` for fixed `#000000` surfaces.
- **Icon mapping** — Use `logos/n2flowjs.ico` (`256×256`) for Windows EXEs, shortcuts, and installer headers; use `logos/n2flowjs-256.png` / `logos/n2flowjs-512.png` for Linux desktop entries and app icons.
- **AV-safe packaging** — Keep Windows and Linux installers lightweight and transparent so antivirus heuristics do not flag them; download or fetch runtime artifacts dynamically and verify them with SHA-256 rather than bundling large payloads inside the launcher binary.
- **No embedded large blobs** — Do not embed archives, runtimes, or oversized binary resources directly into `nhub` executables or installer stubs.
- **Preserve PE `VERSIONINFO`** — On Windows, always compile/retain complete PE `VERSIONINFO` metadata (product name, company, description, file/product version) alongside the embedded `logos/n2flowjs.ico` icon.

## Release-Packaging Checklist

- [ ] Confirm master vectors are unchanged and clean: `logos/n2flowjs.svg` and `logos/n2flowjs-transparent.svg`.
- [ ] Regenerate raster exports if a master SVG changed by running `sh scripts/generate.sh`.
- [ ] Verify all exported assets are present in the release bundle:
  - `logos/n2flowjs-512.png` (`512×512`) and `logos/n2flowjs-256.png` (`256×256`) for desktop/app icons
  - `logos/n2flowjs.png` (`460×460`) for org/profile avatars
  - `logos/n2flowjs-128.png` (`128×128`) and `logos/n2flowjs-64.png` (`64×64`) for web cards, favicons, and badges
  - `logos/n2flowjs.ico` (`256×256`) for Windows installers, EXEs, and shortcuts (with PE `VERSIONINFO` preserved)
- [ ] Include `LICENSE` when redistributing brand assets outside organization repositories.

## License

MIT License — © N2FlowJS
