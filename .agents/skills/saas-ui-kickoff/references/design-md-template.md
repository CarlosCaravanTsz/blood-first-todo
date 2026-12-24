# Short DESIGN.md record

Fill this in two writes.

1. **Draft, at the end of Taste (SKILL.md Step 2), before the library and before any prototype.** Persist `DESIGN.md` with palette, typography, radii, shadows, density and forbidden patterns. Leave the library and base kit as pending.
2. **Update, after the approved prototype.** Change only the library (if Step 3 has not already written it), the approved base kit, and any final token adjustment. Do not reopen taste.

Persist it in the repo as `DESIGN.md` (the Google DESIGN.md file the other skills already read). Do not also write `design.md`: on a case-insensitive disk that is the same file.

Keep the token sections of `templates/DESIGN.saas-premium.md`. Paste the blocks below into `## Overview`, `## Components` and `## Do's and Don'ts`. Lint after each write.

Once `DESIGN.md` is consolidated, later views skip taste and library choice. They start at Explore → one prototype → the 3-phase anti-slop pass → 4 proactive XP proposals.

```markdown
## Overview

<Product>. Direction: <one sentence: density, type, mood>.
Taste path: <A user references | B taste.md defaults | C InspoMCP + 21st.dev inspiration | design-system override>.
Inspiration (direction only, never copied JSX/TSX): <InspoMCP slugs and/or 21st.dev screens Carlos picked, with why>.
Prototype: <code `/preview` | Penpot>. One prototype only.

## Components

- **Library:** <pending until Step 3 | ReUI style `<base>-<variant>` | HeroUI v3 | UI SDK | Effect UI>. One library per project.
- **Base kit:** pending until the approved prototype; then shell `<pick>`; data `<pick>`; detail `<pick>`; home `<pick>`; empty `<pick>`.

## Do's and Don'ts

- Do follow saas-ui-kickoff `references/taste.md`.
- Don't use the forbidden patterns in that file.
- Don't mix component libraries. InspoMCP, 21st.dev and Penpot are not libraries for this repo.
- Don't copy or install JSX/TSX from InspoMCP or 21st.dev.
```

Tokens still live in the DESIGN.md color, type, radius, elevation and spacing sections. This short record does not replace them. The draft freeze is what binds the prototype to validated tokens.
