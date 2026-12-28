# Doc manifests

Each doc has one manifest in this folder. The decision records share `adr.yml`. The manifest fixes the scope and rules of the doc.
Read the manifest before you edit a doc. `manifest.schema.json` describes each field.
A manifest with `mode: starter` reports breaches as warnings. Rewrite the doc, then remove that key.

## Docs

- `docs/adr/`: one file per decision. Its manifest is `adr.yml`.
- `docs/architecture.md`: the parts of the app and how data moves. Its manifest is `architecture.md.yml`.
- `docs/about.md`: the product version. Its manifest is `about.md.yml`.
- `docs/decisions-index.md`: the list of decision records. Its manifest is `decisions-index.md.yml`.
