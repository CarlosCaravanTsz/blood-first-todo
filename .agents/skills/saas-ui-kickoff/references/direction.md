# Taste and direction (before the library)

Run this before picking ReUI, HeroUI, UI SDK or Effect UI. Read [taste.md](taste.md) first. Carlos chooses one path. Do not prototype yet. Do not pick catalog blocks yet.

Before choosing, run the direction log so this project does not repeat the last ones:

```bash
python3 <this skill>/scripts/design_log.py check
```

The store defaults to `~/.no-slop-design/history.json` (override with `NSD_HISTORY`). After Carlos picks a direction, record it:

```bash
python3 <this skill>/scripts/design_log.py add --project <name> --surface <light|dark> --structure "<one line>" --industry <domain>
```

If `check` warns that recent projects share surface, structure or industry, change that axis unless Carlos insists.

| Path | When | What to do |
| --- | --- | --- |
| A. User references | Carlos gives his own products, URLs or screenshots | Measure or describe those references ([taste-capture.md](taste-capture.md)). 3–5 references is enough. |
| B. taste.md defaults | Carlos wants the SaaS 2026 bar, or says default / premium / like Linear | Use [taste.md](taste.md) and the `saas-premium` preset. |
| C. Inspiration MCPs | Carlos wants outside inspiration and has no references | Follow [inspiration.md](inspiration.md). Show **4 different styles**. He picks the base. |

If he brings a design system (tokens, brand book, Figma), use [override.md](override.md) instead of inventing a palette. That override still happens before the library choice.

## Path C rules

Two MCPs, one job: inspiration. Full tool split and the hard rule live in [inspiration.md](inspiration.md).

- **InspoMCP** (`https://inspomcp.dev/api/mcp`, free, no auth): `recommend`, `get_design_system`, `get_screen` for visual direction, landings, public sites, and structured `DESIGN.md` extraction (ranked palette, fonts, type scale, spacing, desktop/mobile pairs).
- **21st.dev MCP** (`https://21st.dev/api/mcp`): `find` in inspiration mode (screens and flows of real apps) + `show` for SaaS, dashboards and operational flows.
- Show 4 styles that differ in hierarchy, rhythm, typography or color mood. Same layout with another accent is one style.
- For each style: one line on why it fits or does not fit this product.
- Carlos picks one base. Record the InspoMCP slugs and/or 21st.dev ids and his pick in `DESIGN.md` → `## Overview`.
- **Hard rule:** never copy or install JSX/TSX from InspoMCP or from 21st.dev. Extract only visual direction, structure, hierarchy and tokens, so the project keeps its single library (ReUI Pro or HeroUI Pro).
- Never add a second component library because an inspiration screen used one.

## Done

Direction is chosen and recorded with `design_log.py add`. Next is the `DESIGN.md` draft freeze in SKILL.md Step 2 (palette, type, radii, shadows, density, forbidden patterns), with `contrast.py` and `build_tokens.py`. Library choice comes after that freeze. Explore with that library's MCP comes after the library, and before any prototype.
