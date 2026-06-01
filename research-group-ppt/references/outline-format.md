# Page-by-Page Outline Format

Use this format for Phase 1. Rewrite the source into a clear proposed outline, then stop for confirmation.

## Header

```markdown
# 组会网页 PPT 逐页大纲（待确认）

## 素材识别
- 视觉模板：
- 主要内容来源：
- 辅助内容来源：
- 参考网页 PPT：
- 默认页数：
- 图片处理原则：
```

If no local template PPTX exists, replace `视觉模板` with:

```markdown
- 未发现本地模板 PPTX。请从以下备选风格中选择：
  - A 电子杂志 × 电子墨水：墨水经典 / 靛蓝瓷 / 森林墨 / 牛皮纸 / 沙丘
  - B 瑞士国际主义：克莱因蓝 IKB / 柠檬黄 / 柠檬绿 / 安全橙
```

## Per-page block

```markdown
## 第 1 页｜封面
- 页面目的：
- 建议标题：
- 副标题：
- 事实来源：
- 视觉依据：
- 图片或图表：
- 图片处理：
- 必须保留：
- 待确认：
```

Repeat for each page.

## Required sequence for a typical 10-page technical deck

Use this as a starting point, then adapt to source evidence:

| Page | Recommended topic |
|---:|---|
| 1 | Cover |
| 2 | Research route |
| 3 | Element-distribution model assumptions |
| 4 | Element-distribution model calculation or evidence |
| 5 | TEM results |
| 6 | TEM interface interpretation |
| 7 | VASP workflow or SQS structure |
| 8 | VASP results |
| 9 | Next-step plan |
| 10 | Summary and discussion |

## Confirmation footer

End with:

```text
请确认逐页大纲。回复“确认，按此生成”后，我再继续制作网页 PPT；
也可以直接指出需要调整的页码、标题、素材或顺序。
```
