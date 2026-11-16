# Research palette

The three PNG figures in `assets/img/research/` inspired a navy, cyan/teal, orange, and white palette. Representative colors: navy `#062b50`, cyan `#00a6c4`, orange `#ff9800`, white `#ffffff`. The site uses darker teal `#007b91` for readable links on white; orange is primarily decorative. Dark mode uses brighter teal and pale text on navy.

## Switch palettes

In `_config.yml`, set:

```yaml
site_palette: research
```

Use `site_palette: original` to restore al-folio's original colors. Restart the preview after a configuration change (`docker compose restart jekyll`), or rebuild and deploy. This is independent of the visitor's light/dark-mode switch.

Edit `assets/css/research-palette.css` to adjust this palette. Original gem styles remain untouched; the palette is loaded after them only when enabled. The local `_includes/head.liquid` is copied from al_folio_core 1.0.15 with a conditional stylesheet link appended. Review this override when upgrading the gem; its tracking manifest is `.al-folio-overrides.yml`.

Research illustrations remain unchanged in both palettes. All page content and layout remain the same when switching.
