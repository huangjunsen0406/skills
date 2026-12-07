---
name: minimalist-svg-architecture
description: >-
  Generate publication-grade technical architecture diagrams, end-to-end closed-loop
  workflows, layered CI/CD pipelines, and system design visuals as clean minimalist
  white-card SVG files (Linear/Vercel/Stripe aesthetic). Use whenever the user asks
  to draw, generate, redesign, or polish an architecture diagram, flowchart, or
  system blueprint in SVG format.
---

# Minimalist SVG Architecture Diagram Skill

Generate crisp, airy, zero-overlap technical architecture SVGs using a restrained white-card design system (pure `#FFFFFF` outer frame, `#FAFAFA` stage containers, `#FFFFFF` inner cards, `1px` crisp borders, disciplined semantic accents, and zero heavy drop shadows).

For exact color tokens, typography rules, and reusable XML snippets, read [design-system.md](./references/design-system.md).
For cross-renderer SVG pitfalls and geometry math, read [renderer-pitfalls.md](./references/renderer-pitfalls.md).
For complete working layouts, inspect [full-loop-architecture.svg](./examples/full-loop-architecture.svg) and [layered-pipeline-architecture.svg](./examples/layered-pipeline-architecture.svg).

## Workflow

Follow these five steps in order. Do not skip Step 5.

### 1. Structure the Information Architecture First

Before writing any SVG:
- Group content into **3–4 horizontal bands** (e.g., Stage 1 Top Row, Stage 2 Middle Split/Funnel, Stage 3 Bottom Delivery Row, optional Foundation Base).
- Limit outer feedback/return loops to **at most 2 side channels** (left margin and right margin) plus short local loops inside a band.
- Use plain, self-explanatory titles and concise bullet points (aim for `<= 28` Chinese characters per line inside a `350–440px` card). Avoid unexplained internal codes unless the user asks for them.
- Decide the semantic role of each node (neutral automation, human approval gate, AI/Spec layer, security/observability, or block/mitigation).

### 2. Calculate Canvas & Coordinate Budget Up Front

Pick a deterministic `viewBox` (no responsive percentages) and lock coordinates mathematically before writing XML:
- **Canvas width**: `1200–1440px` (`1440px` for 3-column full-loop diagrams with left & right side channels; `1240px` for vertically stacked layered pipelines).
- **Outer card frame**: `8px` inset (`x="8" y="8" width="W-16" height="H-16" rx="18"`).
- **Side loop channels**: If using outer vertical return loops, place vertical rails at `x = 36` (left) and `x = W - 36` (right), and start main band containers at `x = 68` through `x = W - 68` (`32px` clearance on both sides).
- **Inter-row corridors**: Leave `40–56px` vertical whitespace between bands whenever horizontal cross-row routing arrows and pill labels pass between them.
- **CJK width budget**: At `font-size: 11.5px`, budget `~12px` per Chinese character and `~6.5px` per ASCII char; ensure at least `16px` horizontal padding inside every card and pill.

### 3. Apply the Minimalist White-Card Design System

Follow [design-system.md](./references/design-system.md) strictly:
- **No heavy drop shadows or dark gradients**: Use subtle surface contrast (`#FFFFFF` canvas → `#FAFAFA` stage group → `#FFFFFF` card) and `1px–1.5px` borders (`#E5E7EB` / `#D1D5DB`).
- **Semantic color restraint**: Keep >70% of the canvas neutral white/gray; reserve accent borders and soft tints strictly for meaning:
  - **Indigo** (`#4F46E5` / `#F5F3FF` / `#C7D2FE`): Spec baseline & AI Agent layers
  - **Teal** (`#0F766E` / `#F0FDFA` / `#5EEAD4`): Security, observability, pass states, knowledge evolution
  - **Amber / Orange** (`#92400E` / `#FFFDF7` / `#F59E0B`): Human approval gates, isolated untrusted sandbox, reject loops
  - **Red** (`#B91C1C` / `#FEF2F2` / `#FCA5A5`): Block, error, auto-mitigation / incident return loop
- **Header + compact Legend**: Center-align title (`21–22px`, `#111827`) and subtitle (`13px`, `#6B7280`), followed by a single-row legend bar (`height="28"`, `rx="14"`) explaining only the colors and dashed lines actually used.

### 4. Write Cross-Renderer Safe SVG Primitives

To guarantee identical rendering in browsers, Figma, Notion, Markdown viewers, and rasterizers (ImageMagick / librsvg / QuickLook), enforce these rules (details in [renderer-pitfalls.md](./references/renderer-pitfalls.md)):
1. **Explicit polygon arrowheads only**: Never use `<marker>` or `marker-end`. Draw crisp `<polygon>` triangles at arrow tips.
2. **Explicit `<line>` segments only**: Never use `<polyline>` for orthogonal connectors. Compose elbows from individual `<line>` tags.
3. **No inline `<tspan>` bold styling inside horizontal `<text>`**: Inline `<tspan>` frequently causes x-offset resets and overlapping text in rasterizers. Use plain single-run `<text>` or separate positioned `<text>` elements.
4. **No `rotate(-90)` on CJK side labels**: Stack vertical Chinese labels character-by-character using `<tspan x="CX" dy="16">` inside a vertical pill `<rect>`.
5. **Terminate arrows cleanly on outer borders**: Every arrow tip must land exactly on the target container/card edge (`y = topBorder` or `x = leftBorder`), never piercing into section titles or card headers.
6. **Declare `font-family` on root `<svg>`**: Set `font-family="'PingFang SC', 'Hiragino Sans GB', 'Microsoft YaHei', -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif"` directly on `<svg>` (not only inside `<style>`).

### 5. Mandatory Validation & Visual Inspection Loop

Never deliver an SVG without running validation and visually inspecting its rendered PNG:

1. Run the bundled validator and renderer:
   ```bash
   bash ./scripts/validate_and_render.sh <path/to/diagram.svg> <path/to/preview.png>
   ```
2. Open `<path/to/preview.png>` with your image-reading tool and check:
   - Zero overlapping text or clipped CJK characters inside cards/pills
   - Zero arrows piercing titles, badges, or unrelated borders
   - Symmetric margins and balanced vertical rhythm
   - Every legend item matches an element in the diagram
3. Fix any visual defect in the SVG, re-run the script, and re-inspect until the render is clean.
