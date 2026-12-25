<p align="center">
  <img src="logos/n2flowjs.svg" alt="N2FlowJS" width="112" height="112" />
</p>

# N2FlowJS Brand Assets

Central repository for official **N2FlowJS** logos and icons reused across organization repositories (`nflow`, `nbase`, docs, web apps, and desktop installers).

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

## Direct CDN / Raw URLs

```markdown
![N2FlowJS](https://raw.githubusercontent.com/N2FlowJS/brand/main/logos/n2flowjs.svg)
```

```html
<link rel="icon" type="image/svg+xml" href="https://raw.githubusercontent.com/N2FlowJS/brand/main/logos/n2flowjs.svg" />
```

## License

MIT License — © N2FlowJS
