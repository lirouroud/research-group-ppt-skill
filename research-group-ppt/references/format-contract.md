# Research Group Deck Format Contract

Apply these rules as hard constraints unless the user explicitly overrides them.

## Priority order

Use this order when requirements conflict:

1. Factual accuracy and source preservation.
2. User-specified hard constraints.
3. Local template PPTX visual standard.
4. Existing local `index.html` content and narrative reference.
5. Upstream guizang-ppt Style A / Style B presets as fallback only.

## Canvas and delivery

- Use a 16:9 HTML deck.
- Default to 10 pages unless the user changes the count.
- Deliver `index.html` with a sibling `images/` directory after outline confirmation.
- Keep only final deliverables after QA cleanup.
- Preserve an existing output deck unless overwriting was explicitly requested.

## Outline confirmation gate

Before generating the final deck:

1. discover template and source files;
2. inspect source content and local `index.html` when available;
3. rewrite and output a page-by-page outline;
4. stop and ask for confirmation.

Do not generate final HTML until the user explicitly confirms.

## Required content

Include these sections when the factual source supports them:

- research route;
- element-distribution model;
- TEM results;
- VASP results;
- next steps.

Preserve:

- experimental numbers and units;
- formulas;
- professional terminology;
- factual conclusions supported by source materials.

Do not invent numbers, sources, paper conclusions, or interpretations.

## Typography

Use these defaults only when the user or local template does not specify fonts:

```css
--sans:"Times New Roman","Microsoft YaHei UI","Microsoft YaHei","微软雅黑",serif;
--sans-zh:"Microsoft YaHei UI","Microsoft YaHei","微软雅黑",sans-serif;
--mono:"Times New Roman","Microsoft YaHei UI","Microsoft YaHei","微软雅黑",serif;
```

Respect these minimum sizes:

| Text role | Minimum |
|---|---:|
| Main body and primary explanation | 18px |
| Card description, list, caption | 16px |
| Meta, label, page number, chart label | 14px |

Prefer shorter copy over reducing font size.

## Template-first visual selection

Search local materials for:

1. exact `模板.pptx`;
2. any PPTX filename containing `模板`.

If found, treat the newest matching file as the visual standard. Use its colors, title hierarchy, spacing, page rhythm, image treatment, headers, footers, and decorative system.

Do not force upstream Style A or Style B aesthetics over a local template.

If no local template exists, offer fallback choices:

### Style A · Electronic magazine / e-ink

- Presets: 墨水经典 / 靛蓝瓷 / 森林墨 / 牛皮纸 / 沙丘.
- Follow upstream `references/layouts.md`.
- Plan light, dark, hero light, and hero dark rhythm.

### Style B · Swiss International Style

- Presets: 克莱因蓝 IKB / 柠檬黄 / 柠檬绿 / 安全橙.
- Use only registered `S01-S22` layouts.
- Use a single accent color.
- Use square corners, 1px hairlines, and generous whitespace.
- Do not add gradients, shadows, rounded corners, glass effects, or decorative borders.

## Scientific images

- Preserve source images whenever possible.
- Do not redraw source images or use AI generation without confirmation.
- Do not crop chart axes, legends, units, scale bars, labels, or key annotations.
- Use `fit-contain` for text-dense screenshots and source-slide evidence blocks.
- Use consistent height and ratio for images in the same group.

## Required QA

- Run common checks for both scaffold styles.
- Run the upstream Swiss validator for Style B.
- Search for `[必填]` and `[选填]`.
- Verify every referenced local image exists.
- Render all slides and inspect a contact sheet.
- Compare against the local template PPTX when present.
