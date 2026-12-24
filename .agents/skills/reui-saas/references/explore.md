# Mandatory ReUI exploration (before code)

Run this on every new screen, module or redesign, and once per project for the base kit. Do not install blocks, open Penpot, or write UI code until the evidence block below is in the reply. `references/taste.md` in `saas-ui-kickoff` is read first. After `DESIGN.md` is consolidated, later views start here.

`get_thumbnail` returns at most **4** images per call. Two calls cover 6–8 candidates, enough to back 4 distinct layout directions.

## 1. Walk the catalog

1. `list_block_groups` — confirm the 7 groups and counts.
2. `list_block_categories` on every group that could serve this product (at least Application, Data Grid, Solutions, and any domain group: Charts, AI & Agents, eCommerce).
3. `compose_page` for the screen intent.
4. **Four searches with different intents**, for example: the primary job ("pipeline board for deals"), a second interaction ("deal list with detail sheet"), a third layout ("deal timeline"), and an adjacent XP from `xp-catalog.md` ("resource gantt for capacity").
5. `get_thumbnail` on **6–8** candidates from **different categories**. Skip a candidate whose thumbnail is the same layout as one already kept. Keep at least 4 thumbnails that each show a different primary layout.

No MCP? Fetch the `.md` twins in `mcp-workflow.md` and open the public preview URLs. Still list every URL you opened.

## 2. Propose 4 distinct layouts

Each option differs in primary layout or interaction (board vs grid vs timeline vs split pane). Same layout with other density or color is one option.

- `references/archetypes.md` is a **starting list**, not a closed menu.
- At least **one** option must come from live exploration and **not** appear in that view's archetype rows.
- After seeing thumbnails, mark one option recommended **for this product** and give a one-line why. Do not default to the first row of the archetype table.
- For every option, one line: kept or discarded, and why.

Key views still go through `saas-ui-kickoff` → `references/propose.md` when the user wants rendered contact sheets.

## 3. Base kit (once per project)

After the first catalog walk, present a curated kit so the user does not review 1,000+ items by hand. One row per category the product needs:

| Category | Pick (1–2) | Thumbnail ids | Why |
| --- | --- | --- | --- |
| App shell | `@reui/app-shell-…` | | |
| Primary data surface | grid / board / calendar / canvas | | |
| Record detail | sheet / page / split | | |
| Dashboard or home | | | |
| Empty / loading | | | |
| Settings or auth if in scope | | | |

Ask the user to approve or correct the kit. Record the approved picks as bullets under `DESIGN.md` → `## Components`. Later screens start from this kit, then still run section 1 for that screen's job.

## 4. Evidence block (required in the reply)

```markdown
### MCP exploration
- Taste: read saas-ui-kickoff references/taste.md
- list_block_groups: <called | MCP unavailable>
- list_block_categories: <groups walked>
- compose_page: <intent>
- search: 1) <intent> 2) <intent> 3) <intent> 4) <intent>
- get_thumbnail: <id, id, …> (6–8 ids, categories: …)
- Options: A <layout> keep/discard — <why>; B …; C …; D … (at least one is off-archetype: <id>)
- Recommended: <option> — <why this product>
```

If a listed tool was not called, the screen is not ready to install. Say which tool failed and use the markdown fallback; do not skip the evidence block.
