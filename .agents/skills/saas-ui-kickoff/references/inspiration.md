# Inspiration MCPs (Step 1, path C)

Use both servers. They cover different surfaces. Inspiration only: extract visual direction, structure, hierarchy and tokens. Never copy or install JSX/TSX from either MCP. The project's single library (ReUI Pro or HeroUI Pro, or the stack library already chosen later) is the only source of components.

| MCP | Endpoint | Auth | Use for | Tools |
| --- | --- | --- | --- | --- |
| InspoMCP | `https://inspomcp.dev/api/mcp` | Free, no auth | Visual direction, landings, public sites, structured `DESIGN.md` extraction | `recommend`, `get_design_system`, `get_screen` |
| 21st.dev MCP | `https://21st.dev/api/mcp` | User's 21st account (OAuth or env key; never write the key into the repo) | SaaS, dashboards, operational flows | `find` in inspiration mode (screens and flows of real apps) + `show` |

## Split

- Landing, marketing site, public pages, or "what should this product feel like": start with InspoMCP.
- App shell, dashboard, POS, CRM, queue, calendar, record detail: start with 21st.dev.
- A product that has both a public site and an app: run both, then pick one visual direction. Do not keep two palettes.

## InspoMCP

1. `recommend` with a plain brief (product, audience, surface). Keep the macrostructure, the exemplar slugs, the palette suggestion, and the desktop/mobile notes. Drop any reference-component payload.
2. On the 1–2 exemplars Carlos keeps, call `get_design_system` and read the extracted `DESIGN.md`: ranked palette, fonts, type scale, spacing, radii, and CSS variables. Map those values onto this skill's token names. Do not paste the source `DESIGN.md` into the repo.
3. Call `get_screen` on those same slugs. Study every viewport and the fold-by-fold structure, including desktop/mobile pairs. Record hierarchy and section order, not markup.

Do not call `get_reference_jsx`, `find_reference_components`, or `find_components` to bring source into the repo. Those tools return JSX. This skill never copies or installs that JSX/TSX.

## 21st.dev MCP

1. `find` with `type: "inspiration"` (or the current inspiration filter the tool schema exposes). Query real app screens and flows: "CRM pipeline", "POS register", "settings with members", not vague style words.
2. Open the previews. Keep screens that differ in layout or flow.
3. `show` the shortlist so Carlos can pick. Record the ids, URLs and his pick.

Do not call `find` with an id to retrieve component, theme or section code. Do not call `create`. Do not install a 21st.dev component. `find` + `show` are for looking; the library skill installs from ReUI or HeroUI later.

## Hard rule

Never copy or install JSX/TSX from InspoMCP or from 21st.dev. Extract only:

- visual direction (mood, density, light/dark)
- structure and hierarchy
- tokens (palette, type, spacing, radii) rewritten into this project's `DESIGN.md`

If a tool result includes source, ignore the source. Rebuild with the project's single library.

## Record

Write the MCP names, slugs or 21st.dev ids, and Carlos's pick in `DESIGN.md` → `## Overview`. Inspiration is direction, never copied code.
