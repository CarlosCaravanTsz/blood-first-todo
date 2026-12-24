# Taste and forbidden patterns

Read this file before any layout, composition or visual decision. Library skills (`reui-saas`, `heroui-saas`, `ui-sdk-saas`, `effect-ui-saas`) and `saas-ui-audit` treat it as the shared craft bar. `DESIGN.md` still wins on tokens.

## Taste (premium SaaS, 2026)

Aim at the craft of Linear, Vercel, Stripe, Raycast and Arc: quiet surfaces, one job per view, and a layout that could not be swapped onto a generic admin template.

| Signal | Do |
| --- | --- |
| Direction | One intentional visual direction per product (density, radius, type). Record it in `DESIGN.md`. Do not restyle per screen. |
| Hierarchy | Page title > section title > body is obvious at a glance. Size and weight steps come from `DESIGN.md` type tokens. Weight stays ≤ 600 in app UI. |
| Numbers | Counts, money, percents and IDs use tabular figures, right-aligned in grids. Pair every KPI with a period or comparison ("vs last 30 days"). |
| Space | Related items sit tight; groups separate with a wider step on the 4px scale. Prefer whitespace over extra cards. |
| Contrast | Body and muted text meet WCAG AA (4.5:1; 3:1 for large text). Status never relies on color alone. |
| Density | Match the product: ops tools stay compact; portals can breathe. Do not mix both densities on one screen. |
| Icons | One family, one stroke weight, one size scale for the whole app. |
| Copy | Sentence case. Buttons are verb + object. Empty states say what belongs here and offer one action. |

## Forbidden patterns (AI slop)

Reject these even when a library demo ships them. Adapt the installed source before audit.

| Pattern | Why it fails | Replace with |
| --- | --- | --- |
| Random purple / indigo gradients, glows, glass, gradient text | Decoration without meaning | Flat `DESIGN.md` surfaces and hairline borders |
| Four identical KPI cards in a row, no period, no comparison | Looks like a dashboard, answers nothing | 3–5 metrics with period, delta and a reason to exist; or drop the row |
| Flat table of plain text, no density, no status chips, no useful columns | Unreadable at real volume | Data grid with sort/filter, status chips, tabular numbers, row actions |
| Mixed icon families or mixed fill/outline weights | Visual noise | One set for the app |
| Nested cards, eyebrow labels, colored side stripes, hero-metric (giant number + tiny label) | Template tells | Spacing, type hierarchy, KPI at `headline-lg` |
| Same layout on every screen (sidebar + 4 KPIs + table) | Catalog unused; product feels cloned | Distinct primary layout per job (board, timeline, split pane, canvas, calendar) |
| Marketing chrome inside the app shell (huge display type, photo heroes) | Wrong surface | App type scale and shell |
| Placeholder brands, lorem, "John Doe" | Breaks trust | Domain data from the repo |

## Structural and conceptual slop

These are layout and meaning failures, not color tells. Written for this skill; not copied from another catalog.

| Pattern | Slop when | Not slop when |
| --- | --- | --- |
| Four huge KPI cards by reflex | The row is the default first screen and none of the numbers changes a decision | Each metric has a period, a comparison, and a job on this screen (POS close, CRM forecast). Fewer than four is fine. |
| Gratuitous bento | Tiles of different sizes decorate a page that is really one list or one task | The tiles are different jobs with different density (queue, map, detail) and the size follows the job |
| Decorative charts | A chart has no axis meaning, no action, and no number a person can use | The chart answers a question on this screen (trend vs target, funnel drop, hourly sales) and the same figure is also readable as text |
| Generic filler copy | Headings like "Operational clarity", "Welcome back", "Unlock insights" | Copy names the object and the next action ("3 invoices overdue", "Open shift") |

## How to use it

1. Read this file at kickoff, before the library choice, and again before proposing or building a screen. Path B in `direction.md` uses this file as the default direction.
2. When two layouts both fit the jobs, pick the one that better matches this taste and does not hit a forbidden pattern.
3. `saas-ui-audit` fails the matching checklist IDs; do not weaken a check to keep a slop pattern.
