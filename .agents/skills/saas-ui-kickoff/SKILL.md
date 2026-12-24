---
name: saas-ui-kickoff
description: Use at the start of a SaaS web app, before building any UI: sets taste and direction first (user references, taste.md defaults, or inspiration from InspoMCP and 21st.dev), freezes a DESIGN.md draft with validated tokens, picks one component library, then requires MCP Explore before any prototype. Asks for the ReUI <base>-<variant> style instead of assuming base-nova.
---

# SaaS UI kickoff

Output: `DESIGN.md` at the repo root (Google DESIGN.md format, lints with 0 errors), a generated theme CSS file, and the chosen library recorded in `DESIGN.md` → `## Components`.

Precedence for every later UI decision: `DESIGN.md` > library skill (`reui-saas`, `heroui-saas`, `ui-sdk-saas` or `effect-ui-saas`) > `saas-ui-audit` rules.

Read [references/taste.md](references/taste.md) before choosing a preset, proposing layouts or handing off. It is the shared craft bar and the forbidden-pattern list.

Workflow order, no skipping: **taste / direction → freeze `DESIGN.md` draft → one UI library → Explore with that library's MCP → one prototype → update `DESIGN.md` (base kit) → anti-slop in 3 phases → 4 proactive XP proposals**. Never prototype in Penpot or in code before Explore. Never run two prototypes. Never pick ReUI/HeroUI catalog blocks before the `DESIGN.md` draft is frozen.

When `DESIGN.md` is already consolidated, later views skip taste and library choice and start at Explore.

## Requirements

| Tool | Version | Check |
| --- | --- | --- |
| Node | ≥ 20 (tested 24.22.1) | `node -v` |
| `@google/design.md` CLI | 0.4.0 (via npx) | `npx -y @google/design.md@0.4.0 spec \| head -3` |
| Playwright + Chromium (path A measure and propose mode) | 1.65.2 | `npx playwright --version` inside the tools dir |
| InspoMCP (path C, public sites) | hosted | `https://inspomcp.dev/api/mcp` (free, no auth) |
| 21st.dev MCP (path C, SaaS flows) | hosted | `https://21st.dev/api/mcp` |

## Step 1. Taste and direction (before the library)

Follow [references/direction.md](references/direction.md). Carlos picks one path:

| Path | Source |
| --- | --- |
| A | His own visual references (3–5 products, URLs or screenshots) |
| B | Defaults in [references/taste.md](references/taste.md) (Linear, Vercel, Stripe, Raycast, Arc) |
| C | Inspiration MCPs, documented in [references/inspiration.md](references/inspiration.md). Show **4 different styles**, he picks the base. Inspiration only |

Path C uses both servers, with a clear split:

- **InspoMCP** (`https://inspomcp.dev/api/mcp`, free and without auth): `recommend`, `get_design_system` and `get_screen` for visual direction, landings, public sites, and structured `DESIGN.md` extraction (ranked palette, fonts, type scale, spacing, desktop/mobile pairs).
- **21st.dev MCP** (`https://21st.dev/api/mcp`): `find` in inspiration mode (screens and flows of real apps) + `show` for SaaS, dashboards and operational flows.

**Hard rule:** never copy or install JSX/TSX from InspoMCP or from 21st.dev. Extract only visual direction, structure, hierarchy and tokens, so the project keeps its single library (ReUI Pro or HeroUI Pro).

Ask once if unclear; default to B. A user-supplied design system uses [references/override.md](references/override.md) and still happens before the library choice. `ui-ux-pro-max` can optionally assist with color/type pairings before the draft freeze.

### B. saas-premium preset

1. `cp <this skill>/templates/DESIGN.saas-premium.md DESIGN.md`
2. Edit `name`, `description` and `## Overview` to the product. Keep tokens unless the user asks.
3. Evidence for each value: [references/saas-premium.md](references/saas-premium.md).

### A. Measure references

Follow [references/taste-capture.md](references/taste-capture.md). Done when every token in the template has a measured value or an explicit "chosen, not measured" note.

### Design-system override

Follow [references/override.md](references/override.md). The user's values replace preset tokens; never copy the source's prose, images or font files into the repo or this skill.

Fill [references/design-md-template.md](references/design-md-template.md) into the `DESIGN.md` draft (direction and inspiration now; library and base kit stay pending).

## Step 2. Freeze the DESIGN.md draft (before the library and the prototype)

Close Taste here. Do not choose ReUI/HeroUI catalog blocks and do not assemble a prototype until this draft exists and the token checks pass.

Write the draft `DESIGN.md` with palette, typography, radii, shadows, density and forbidden patterns. Library and base kit stay pending ([references/design-md-template.md](references/design-md-template.md)).

```bash
python3 <this skill>/scripts/design_log.py check
python3 <this skill>/scripts/design_log.py add --project <name> --surface <light|dark> --structure "<one line>" --industry <domain>
npx -y @google/design.md@0.4.0 lint DESIGN.md
```

| Finding | Action |
| --- | --- |
| any `error` | fix, re-run |
| `contrast-ratio` warning | fix the color (darken text or change surface), re-run |
| `orphaned-tokens` warning | expected for page-level colors; leave |
| `token-like-ignored` on `motion` | expected: CLI 0.4.0 ignores `motion` in exports; keep the tokens (spec-valid) |

Done when `summary.errors` is 0 and no `contrast-ratio` warnings remain.

Then verify real contrast and the token export (WCAG AA is the gate; APCA Lc is reported beside it):

```bash
npx -y @google/design.md@0.4.0 export --format dtcg DESIGN.md > design-tokens.json
python3 <this skill>/scripts/build_tokens.py design-tokens.json --check
python3 <this skill>/scripts/contrast.py "#171717" "#FAFAFB"
```

Replace the pair with the DESIGN.md `on-surface` and `background` values, and repeat for muted text on `surface-muted`. A WCAG fail blocks the library choice. Report the APCA Lc beside each pair.

Token rules that the 0.4.0 exporter enforces:
- Colors flat, kebab-case: `background`, `dark-background`. Nested groups (`light: {…}`) lint fine but break `export --format css-tailwind`.
- Dimensions in `px`, `em` or `rem`; durations in `ms`.

The prototype later is born bound to these validated tokens. After the approved prototype, only update `DESIGN.md` to freeze the approved base kit and any final adjustment (Step 6).

## Step 3. Pick the library (one per project)

Pick by stack first, first matching row wins:

| Stack signal | Library | Skill |
| --- | --- | --- |
| Frontend is Effect (`effect` ≥ 4.2 in the web app, or the team wants Elm-style components + Effect end to end) | Effect UI | `effect-ui-saas` |
| Existing HeroUI code (`@heroui/*` in package.json) | HeroUI v3 | `heroui-saas` |
| Non-React framework (Vue/Nuxt, Svelte, Solid, Angular, web components) | UI SDK | `ui-sdk-saas` |
| React, but the user brings a fully custom design system and wants unstyled parts | UI SDK | `ui-sdk-saas` |
| React (default) | ReUI | `reui-saas` |

One library per project. Never mix ReUI and HeroUI: both define `--accent` with different meanings (shadcn: hover background, HeroUI: brand color). Never add a React library to an Effect UI app.

The only exception: a ReUI project may add these UI SDK parts, because ReUI has no equivalent: Token Input, Trigger Menu, Image Cropper, Waterfall. Style them with the project's shadcn variables; nothing else from UI SDK. Record them in DESIGN.md (template below). Rules: `reui-saas` → "UI SDK gap components".

React only, ReUI vs HeroUI when no stack row decided it:

| Signal | ReUI | HeroUI |
| --- | --- | --- |
| Existing shadcn/ui code or `components.json` | ✓ | |
| Need to own and edit component source (copied into repo) | ✓ | |
| Heavy data grids, Kanban, dashboards from ready blocks | ✓ | ✓ (Pro Data Grid, KPI) |
| Prefer npm package updates over owned source | | ✓ |
| React Aria accessibility primitives required | | ✓ |
| Native-like mobile web, HeroUI Native planned | | ✓ |
| Team already licensed only HeroUI Pro | | ✓ |
| No strong signal | ✓ | |

### Step 3b. Pick the ReUI style (`<base>-<variant>`) — never assume `base-nova`

When ReUI is chosen, **do not assume `base-nova`**. First check if `components.json` already exists in the repo with a valid `<base>-<variant>` style (if so, confirm with the user whether to keep it). Otherwise, present the options below with a concise recommendation matched to the product and `DESIGN.md`, and **ask the user to choose** before writing the library into `DESIGN.md` or initializing shadcn.

1. **Primitive base (`<base>`):**

| Base | Underlying primitives | Pick when |
| --- | --- | --- |
| `base` | Base UI | Default for new apps; modern headless primitives (`render` prop), clean Tailwind v4 ergonomics |
| `radix` | Radix UI | Existing Radix/shadcn codebase, or team depends on Radix ecosystem (`asChild` pattern) |

2. **Visual variant (`<variant>`):**

| Variant | Look & density | Best fit / product examples |
| --- | --- | --- |
| `vega` | Clean, neutral, familiar shadcn feel | General-purpose B2B SaaS, Stripe/Vercel-style admin panels |
| `nova` | Reduced padding and margins; crisp control height | Dense daily work tools: Linear, Attio, CRMs, issue trackers |
| `mira` | Ultra-compact, built for high-signal screens | Trading desks, SRE/NOC consoles, heavy support queues, multi-pane ops |
| `lyra` | Boxy, sharp corners; made for mono fonts | Developer tools, CLI/infra dashboards, observability, Railway-like UIs |
| `maia` | Rounded corners with generous breathing room | Consumer-facing SaaS, booking/wellness platforms, client portals, creator tools |
| `luma` | Fluid, luminous, soft surfaces | Modern AI workspaces, collaborative docs, creative/design tools |
| `rhea` | Soft/luminous like Luma, tightened for density | AI copilots with sidebars, multi-view productivity suites, modern analytics |
| `sera` | Editorial and typographic character | Fashion/retail CRMs, publishing/CMS platforms, curated commerce, media workspaces |

Every pairing of `<base>` × `<variant>` is valid in the ReUI registry (`https://reui.io/r/{style}/{name}.json`); any style outside these lists 404s. Only fall back to `base-nova` if the user explicitly says "default" or "pick for me".

Record the choice as the first bullet of `## Components` in DESIGN.md:

```markdown
- **Library:** ReUI (shadcn registry, style `<base>-<variant>`). One library per project; do not add HeroUI.
```

Other choices, same position:

```markdown
- **Library:** HeroUI v3 (+ HeroUI Pro). One library per project; do not add shadcn/ReUI.
- **Library:** UI SDK (`@ui-sdk/react` + `@ui-sdk/core` <version>, unstyled; look from DESIGN.md via `--ds-*`). One library per project.
- **Library:** Effect UI (`effect/ui` + `effect/ui/kit`, effect <version>). One library per project; no React libraries.
```

ReUI project using the exception, as the second bullet:

```markdown
- **Gap components:** UI SDK Token Input, Trigger Menu (only these; styled with shadcn variables).
```

## Step 4. Generate the theme CSS

```bash
npx -y @google/design.md@0.4.0 export --format dtcg DESIGN.md > design-tokens.json
node <this skill>/scripts/design-to-theme.mjs design-tokens.json shadcn > app/design-theme.css   # ReUI
node <this skill>/scripts/design-to-theme.mjs design-tokens.json heroui > app/design-theme.css   # HeroUI
node <this skill>/scripts/design-to-theme.mjs design-tokens.json headless > src/design-theme.css # UI SDK, Effect UI
```

- `headless` writes library-neutral `--ds-*` variables (colors, radius, spacing, type sizes, fonts, `--ds-duration`), dark on `.dark` / `[data-theme="dark"]` / OS setting. The 0.4.0 exporter drops `lineHeight`; the headless templates fall back to sensible line heights.

- Do not import `export --format css-tailwind` output into a shadcn or HeroUI app: its `--color-primary`, `--color-accent`, `--radius-md` override the library's own mappings. Use it only for plain Tailwind v4 apps: `npx -y @google/design.md@0.4.0 export --format css-tailwind DESIGN.md > theme.css`.
- Wiring the file into the app is the library skill's step 1.

## Step 5. Explore with the library MCP (before any prototype)

Do not open Penpot and do not write UI code until Explore has run for the chosen library. Catalog blocks come from that library only, never from InspoMCP or 21st.dev.

| Library | Explore |
| --- | --- |
| ReUI | `reui-saas` → `references/explore.md` (MCP walk, 4 searches, 6–8 thumbnails, 4 distinct layouts, evidence block) |
| HeroUI | `heroui-saas` → `references/explore.md` (docs MCP + layout inspiration; 4 compositions) |
| UI SDK / Effect UI | those skills' 4 distinct layout proposals, from their own parts only |

Do not record the base kit yet. That freeze happens after the approved prototype (Step 6).

## Step 6. Choose one prototype

Pick **one**. Never both.

| Choice | Use when | Rule |
| --- | --- | --- |
| **Code (default)** | Own or internal SaaS, POS, CRM | Branch or route `/preview`. Faster, faithful to the DOM, real tables, responsive layout and touch targets, using the library already chosen and the tokens frozen in Step 2. Avoids rework. |
| **Penpot + MCP** | Only when it helps: a new project where an external client must comment on and approve the shell plus the hero views before code, or a very visual landing | Feed Penpot the tokens and the blocks already found in Step 5. Do not invent a second visual system. |

After the prototype is approved, update `DESIGN.md` only to freeze the approved base kit and any final adjustment. Re-lint if a token changed. Do not reopen taste or invent a second palette.

After the prototype choice, key views still get 4 distinct layout options. ReUI / HeroUI rendered sheets: [references/propose.md](references/propose.md). On the code path, those sheets live under `/preview` or `/_options` and are deleted after the pick.

Optional **Composition Council** (recommended for ReUI Key Views, App Shell & New XPs): before installing candidates, run 1 read-only round with **Opus 5.5**, **Neon**, and **GPT 6.2 Sol** at **High** reasoning effort over the MCP-verified shortlist to grill trade-offs and pick the 4 strongest distinct finalists (playbook: `reui-saas` → `references/composition-council.md`).

Skip rendered propose mode when the user says so, for UI SDK / Effect UI, and for views already in `## Composition`.

## Step 7. Anti-slop / audit (exact order, 3 phases)

Run these three phases in this order. Do not skip ahead and do not repeat a phase that already passed.

1. **`saas-ui-audit`**. Playwright desktop 1440×900 and mobile 390×844, plus the operational POS/CRM rules. Optional Hallmark `sloplint --scope app` with no themes and no stamp.
2. **Motion and stress pass with Emil Kowalski:** `review-animations`, `improve-animations`, `break-ui`, `fix-layout-shift`. Flag hover that combines `scale` and `translateY`, modals that enter from `scale(0.6)`, drawers slower than 250ms or eased with `ease-in`, and actions that appear only on hover.
3. **Final polish with Impeccable.** Always respect `DESIGN.md` above everything else.

`DESIGN.md` still wins in every phase.

## Step 8. Hand off

Load the library skill and build: `reui-saas`, `heroui-saas`, `ui-sdk-saas` or `effect-ui-saas`. Key views follow `## Composition`. After each view, run the same 3-phase anti-slop order from Step 7, then deliver 4 proactive XP proposals.

Later views, once `DESIGN.md` is consolidated: Explore → code → Step 7 (3 phases) → 4 proactive proposals.

## Done checklist

- [ ] `DESIGN.md` at repo root, sections in spec order: Overview, Colors, Typography, Layout, Elevation & Depth, Shapes, Motion & Micro-interaction, Voice & Content Strategy, Components, Composition, Do's and Don'ts
- [ ] Taste closed with a frozen `DESIGN.md` draft (palette, type, radii, shadows, density, forbidden patterns) before the library and before any prototype
- [ ] lint: 0 errors, 0 `contrast-ratio`
- [ ] `design_log.py`, `contrast.py` (WCAG + APCA) and `build_tokens.py --check` ran on the draft tokens
- [ ] `## Components` first bullet names exactly one library (plus the optional ReUI gap-components bullet)
- [ ] ReUI projects: `<base>-<variant>` style confirmed with the user in Step 3b (never assumed) and recorded in `## Components`
- [ ] `design-tokens.json` and the theme CSS (`app/design-theme.css` or `src/design-theme.css`) generated from the current DESIGN.md
- [ ] propose mode (ReUI/HeroUI): one `## Composition` row per proposed key view; `app/%5Foptions` and scratch components deleted
- [ ] Taste path A, B or C chosen before the library; path C used InspoMCP and/or 21st.dev as documented, showed 4 styles, and copied no JSX/TSX
- [ ] Explore ran before any Penpot or code prototype; exactly one prototype was chosen
- [ ] After the approved prototype, `DESIGN.md` was only updated to freeze the base kit and any final adjustment
- [ ] Anti-slop ran in order: `saas-ui-audit` (1440×900 and 390×844, POS/CRM rules, optional `sloplint --scope app`) → Emil (`review-animations`, `improve-animations`, `break-ui`, `fix-layout-shift`) → Impeccable, with `DESIGN.md` winning
- [ ] `DESIGN.md` records direction, inspiration, library, base kit and forbidden patterns (`references/design-md-template.md`)
- [ ] `references/taste.md` read; library skill exploration evidence included before hand-off
- [ ] no copied third-party prose, images, font files, or JSX/TSX from InspoMCP or 21st.dev
