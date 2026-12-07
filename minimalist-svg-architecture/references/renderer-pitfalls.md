# Cross-Renderer SVG Pitfalls & Layout Checklist

Real rendering bugs encountered when exporting technical architecture SVGs across browsers, Figma, Notion, ImageMagick (`magick`), and QuickLook — and how to avoid all of them permanently.

## 1. Never Use `<marker>` / `marker-end`

- **Symptom**: Arrowheads disappear completely or scale inconsistently in ImageMagick MSVG, older Markdown previewers, and some PDF exporters.
- **Fix**: Draw explicit `<polygon>` triangles at the exact tip coordinate and stop the `<line>` `6px` before the tip.

## 2. Never Use `<polyline>` for Orthogonal Connectors

- **Symptom**: Some SVG parsers (including ImageMagick MSVG) drop `<polyline>` strokes or corrupt subsequent transform states in the same document.
- **Fix**: Split every orthogonal elbow into explicit `<line x1="" y1="" x2="" y2=""/>` elements.

## 3. Never Put Inline `<tspan font-weight="700">` Inside Horizontal `<text>`

- **Symptom**: Rasterizers reset the x-cursor on the closing `</tspan>` and render the bold prefix and remaining text on top of each other (garbled overlap).
- **Bad**:
  ```xml
  <text x="70" y="978">• <tspan font-weight="700">幂等总览</tspan>：带隐藏锚点更新</text>
  ```
- **Good**: Use plain single-run `<text>`:
  ```xml
  <text x="70" y="978">• 幂等总览：带隐藏锚点更新</text>
  ```
  Or render two separate `<text>` nodes with explicit `x` coordinates.

## 4. Never Use `transform="rotate(-90)"` on CJK Side Labels

- **Symptom**: Multi-argument `rotate(-90 cx cy)` or combined `translate(...) rotate(-90)` causes CJK labels to vanish or jump to `(0, 0)` in non-browser renderers, and rotated Chinese characters are harder to scan anyway.
- **Fix**: Use vertical single-character `<tspan x="CX" dy="16">` stacking inside a vertical rounded `<rect width="24">`.

## 5. Always Declare `font-family` on the Root `<svg>` Element

- **Symptom**: If `font-family` is only declared in `<style>` CSS classes, non-CSS-compliant renderers fall back to a Latin-only serif font and render Chinese text as empty tofu boxes (`□□□`).
- **Fix**: Put `font-family="'PingFang SC', 'Hiragino Sans GB', 'Microsoft YaHei', -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif"` directly on `<svg>`.

## 6. Avoid Emoji / Rare Unicode Checkmarks (`☑`, `✅`, `🚀`)

- **Symptom**: System sans-serif fonts often lack color emoji glyphs in SVG rasterization, leaving blank squares.
- **Fix**: Use crisp ASCII (`[x]`), simple geometric symbols (`•`, `→`, `∥`, `① ② ③`), or small SVG `<circle>` / `<rect>` badges.

## 7. Arrow Termination Geometry

- **Common Bug**: Routing a downward corridor arrow to an inner card's `y` instead of the stage container's top edge causes the arrow shaft to slice through the stage container's section title.
- **Fix**:
  - Cross-band vertical arrows MUST terminate on the **target band container's outer border** (`y = containerY`), OR enter through an open gap where no title sits.
  - Horizontal side-channel arrows (`x = 36` or `x = W - 36`) MUST terminate on the band container's left/right border (`x = 68` or `x = W - 68`).

## 8. Pre-Delivery Visual QA Checklist

After running `scripts/validate_and_render.sh` and opening the PNG:
1. Check every card's right margin: does any bullet line touch or cross the right border?
2. Check every pill badge: is the text horizontally centered with `>= 8px` breathing room on both left and right?
3. Check every corridor arrow: does any line cross through text or poke past its arrowhead?
4. Check left and right outer margins: do side return rails stay completely clear of main containers (`>= 24px` gap)?
5. Check bottom padding: is the bottommost card cleanly inside the outer frame (`>= 24px` gap)?
