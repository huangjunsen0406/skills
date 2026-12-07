# Minimalist White-Card SVG Design System

Exact visual tokens and copy-pasteable SVG primitives extracted from verified production diagrams.

## 1. Root SVG & Typography Stylesheet

Always declare `font-family` on `<svg>` directly AND define concise classes in `<defs><style>`:

```xml
<svg xmlns="http://www.w3.org/2000/svg"
     viewBox="0 0 1440 1072" width="1440" height="1072"
     font-family="'PingFang SC', 'Hiragino Sans GB', 'Microsoft YaHei', -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif">
  <defs>
    <style>
      .title       { font-size: 22px;   font-weight: 700; fill: #111827; }
      .subtitle    { font-size: 13px;   fill: #6B7280; }
      .sec-label   { font-size: 13px;   font-weight: 700; fill: #1F2937; }
      .card-title  { font-size: 14px;   font-weight: 700; }
      .card-body   { font-size: 11.5px; fill: #4B5563; }
      .mini-title  { font-size: 11.8px; font-weight: 700; fill: #111827; }
      .mini-body   { font-size: 11px;   fill: #6B7280; }
      .badge-text  { font-size: 11px;   font-weight: 700; }
      .pill-text   { font-size: 11px;   font-weight: 600; }
      .arrow-label { font-size: 11px;   font-weight: 600; }
      .legend-text { font-size: 11.5px; fill: #4B5563; }
    </style>
  </defs>

  <!-- Pure White Outer Card Frame -->
  <rect width="1440" height="1072" fill="#FFFFFF"/>
  <rect x="8" y="8" width="1424" height="1056" rx="18" fill="#FFFFFF" stroke="#E5E7EB" stroke-width="1.2"/>
</svg>
```

## 2. Color Token Table

| Semantic Role | Card Fill | Border Stroke | Badge / Pill Fill | Title / Label Fill | Line / Arrow Color |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Canvas / Stage Group** | `#FAFAFA` | `#E5E7EB` (`1.2px`) | `#F3F4F6` | `#1F2937` | `#6B7280` |
| **Neutral Auto Card** | `#FFFFFF` | `#E5E7EB` (`1.2px`) | `#F3F4F6` | `#111827` | `#6B7280` |
| **Engineering / L1** | `#FFFFFF` | `#CBD5E1` (`1.3px`) | `#F1F5F9` | `#1E293B` | `#6B7280` |
| **Spec / AI / GitHub** | `#FDFCFF` / `#FFFFFF` | `#C7D2FE` / `#A5B4FC` | `#F5F3FF` / `#EEF2FF` | `#312E81` / `#4338CA` | `#6366F1` / `#4F46E5` |
| **Security / Observability / Pass / Evolution** | `#FFFFFF` | `#5EEAD4` / `#99F6E4` | `#F0FDFA` | `#0F766E` | `#0F766E` |
| **Human Approval Gate / Sandbox** | `#FFFDF7` | `#F59E0B` (`1.5px`) | `#FEF3C7` | `#92400E` | `#EA580C` |
| **GitLab / Reject Loop** | `#FFF7ED` | `#FDBA74` (`1px`) | `#FFF7ED` | `#C2410C` | `#EA580C` |
| **Block / Mitigation / Error Loop** | `#FFFFFF` | `#FCA5A5` (`1.4px`) | `#FEF2F2` | `#B91C1C` | `#DC2626` |

## 3. Core Component Templates

### A. Numbered Stage Card (with subtle header divider)

```xml
<g transform="translate(88, 162)">
  <rect width="346" height="120" rx="10" fill="#FFFFFF" stroke="#E5E7EB" stroke-width="1.2"/>
  <rect x="12" y="12" width="26" height="20" rx="5" fill="#F3F4F6" stroke="#D1D5DB" stroke-width="1"/>
  <text x="25" y="26" text-anchor="middle" class="badge-text" fill="#374151">01</text>
  <text x="46" y="26" class="card-title" fill="#111827">模块标题</text>
  <line x1="12" y1="40" x2="334" y2="40" stroke="#F3F4F6" stroke-width="1"/>
  <text x="14" y="59" class="card-body">• 第一条核心能力说明</text>
  <text x="14" y="79" class="card-body">• 第二条核心能力说明</text>
  <text x="14" y="99" class="card-body">• 第三条核心能力说明</text>
</g>
```

### B. Human Approval Gate Card

```xml
<g transform="translate(912, 158)">
  <rect width="440" height="128" rx="10" fill="#FFFDF7" stroke="#F59E0B" stroke-width="1.6"/>
  <rect x="12" y="12" width="76" height="20" rx="5" fill="#FEF3C7" stroke="#F59E0B" stroke-width="0.9"/>
  <text x="50" y="26" text-anchor="middle" class="badge-text" fill="#92400E">人工卡点 1</text>
  <text x="96" y="26" class="card-title" fill="#92400E">方案审批（人机共驾）</text>
  <line x1="12" y1="40" x2="428" y2="40" stroke="#FEF3C7" stroke-width="1"/>
  <text x="14" y="59" class="card-body">• 审批依据与动作说明</text>
</g>
```

### C. Explicit Polygon Arrowheads (All 4 Directions)

Use `9px` length × `9px` base width (`±4.5px`), tipping directly on `(tx, ty)`:

- **Pointing Right** to `(tx, ty)`:
  `<polygon points="{tx},{ty} {tx-9},{ty-4.5} {tx-9},{ty+4.5}" fill="#6B7280"/>`
- **Pointing Left** to `(tx, ty)`:
  `<polygon points="{tx},{ty} {tx+9},{ty-4.5} {tx+9},{ty+4.5}" fill="#EA580C"/>`
- **Pointing Down** to `(tx, ty)`:
  `<polygon points="{tx},{ty} {tx-4.5},{ty-9} {tx+4.5},{ty-9}" fill="#6B7280"/>`
- **Pointing Up** to `(tx, ty)`:
  `<polygon points="{tx},{ty} {tx-4.5},{ty+9} {tx+4.5},{ty+9}" fill="#DC2626"/>`

Stop the `<line>` `6px` short of the tip so the stroke never pokes past the triangle apex.

### D. Corridor Orthogonal Connector with Centered Pill Label

```xml
<line x1="976" y1="286" x2="976" y2="344" stroke="#6B7280" stroke-width="1.8"/>
<line x1="976" y1="344" x2="253" y2="344" stroke="#6B7280" stroke-width="1.8"/>
<line x1="253" y1="344" x2="253" y2="360" stroke="#6B7280" stroke-width="1.8"/>
<polygon points="253,366 248.5,357 257.5,357" fill="#6B7280"/>
<rect x="526" y="334" width="176" height="20" rx="10" fill="#FFFFFF" stroke="#D1D5DB" stroke-width="1"/>
<text x="614" y="348" text-anchor="middle" class="arrow-label" fill="#374151">方案放行 · 进入编码与验证</text>
```

### E. Vertical CJK Side-Margin Pill (Zero Rotation Bugs)

For `N` Chinese characters at `11px` font size and `16px` vertical pitch:
- Pill height `H = N * 16 + 18`
- First character `y = pillY + 22`

```xml
<rect x="24" y="576" width="24" height="190" rx="12" fill="#F0FDFA" stroke="#5EEAD4" stroke-width="1"/>
<text x="36" y="600" text-anchor="middle" class="arrow-label" fill="#0F766E">
  <tspan x="36" dy="0">工</tspan>
  <tspan x="36" dy="16">程</tspan>
  <tspan x="36" dy="16">底</tspan>
  <tspan x="36" dy="16">座</tspan>
</text>
```
