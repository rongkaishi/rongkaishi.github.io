# Publications from Markdown records

The Publications page and About's selected publications now read `_bibliography/*.md` directly at build time. No Python export or intermediate `papers.bib` is needed.

## Record format

- YAML `id`: unique, stable card identifier.
- YAML `title`, `authors` (list), `year`, `doi`: card information. Supplied YAML values take precedence over the BibTeX equivalents; absent values fall back to BibTeX.
- `scholar_date` controls newest-first ordering on Publications and About. Month-only entries appear after fully dated entries in that month. Year-only entries appear last in that year. A missing date falls back to the publication year. Equal dates are ordered by ID.
- Journal and conference names come from `journal` and `booktitle` in the BibTeX block.
- `website_include`: ignored. Every Markdown record directly inside `_bibliography` is included. Nested folders are skipped.
- `website_selected`: boolean, default `false`; selects papers for About.
- `website_thumbnail`: filename under `assets/img/publication_preview/`, or that full site-relative path; empty/false means absent.
- `website_pdf`: filename under `assets/pdf/`, or that full site-relative path; empty/false means absent.
- `## BibTex`: exactly one fenced `bibtex` block with one valid entry. The original block is shown by the Bib button, and its `abstract` field supplies the Abs panel. Keep this block suitable for public display.

Records and `papers.bib` are not rewritten. Dataview sections, maintenance notes, and other note content are not rendered. YAML IDs can differ from BibTeX keys: the former identifies the card, while the latter stays intact in the displayed citation. Missing thumbnails and PDFs produce a warning and omit that asset from the card. Malformed records and duplicate IDs fail the build with a record filename.

## Rendering

The personal-site plugin `_plugins/markdown_publications.rb` registers `{% markdown_publications %}`. It builds an in-memory bibliography and reuses Jekyll Scholar's grouping, filtering and al-folio's publication layout. This retains search and the existing card buttons. No new dependency is needed.

- All publications: `{% markdown_publications %}`.
- Selected papers: `{% markdown_publications --group_by none --query @*[selected=true]* %}`.

The local `selected_papers.liquid` override routes About to this tag. The `bib.liquid` override preserves the original BibTeX block instead of removing custom fields from it; ordinary bibliography calls still use the original filtering behavior. Both overrides are tracked in `.al-folio-overrides.yml`.

Restart Jekyll after changing plugin code. Normal record changes are picked up on rebuild. The deployment workflow includes `_plugins/**` changes. GitHub Actions builds custom plugins; GitHub Pages' restricted built-in Jekyll build alone cannot run this adapter.

## Restore the previous source

Replace `markdown_publications` with `bibliography` in `_pages/publications.md` and `_includes/selected_papers.liquid`. Restore `_bibliography/papers.bib` before switching back. Do not remove Jekyll Scholar: the new adapter still uses its renderer.
