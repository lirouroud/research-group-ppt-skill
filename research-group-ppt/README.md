# research-group-ppt

一个面向 Codex 的科研组会网页 PPT Skill。

它会读取本地研究进展素材，优先识别 `模板.pptx`，先输出逐页大纲，等待确认后再生成可翻页的 HTML 汇报。工作流强调科研内容保真：实验数据、公式、单位、专业术语、图例、坐标轴和比例尺不得随意修改或裁切。

## 适用场景

- 课题组组会 PPT
- 科研进展汇报
- 实验结果阶段总结
- TEM、SEM、VASP、DOS、力学或热学结果整理
- 将旧 PPT 重组为可翻页网页汇报

## 核心特点

### 1. 本地模板优先

视觉风格优先级：

1. 精确匹配 `模板.pptx`
2. 文件名中包含“模板”的 PPTX
3. 多个候选模板中选择最新版
4. 未找到模板时，才提供内置风格

存在本地模板时，配色、标题层级、留白、页眉页码、装饰元素和图片布局均以模板为准，不会强行套用瑞士风或杂志风。

### 2. 先确认大纲，再生成页面

工作流分为两个阶段：

**Phase 1：素材识别与逐页大纲**

- 扫描模板、最新研究进展 PPTX、已有 `index.html` 和图片素材
- 提取数据、公式、专业术语和图表证据
- 输出默认 10 页逐页大纲
- 停止生成，等待确认

**Phase 2：生成、校验与预览**

- 收到“确认，按此生成”后才创建网页 PPT
- 输出新的 `index.html` 和同级 `images/`
- 保留旧文件，不默认覆盖
- 运行校验器并逐页渲染检查

### 3. 科研内容保真

- 保留实验数值与单位
- 保留公式和专业术语
- 不编造素材未支持的结论
- 图表默认完整展示
- 不裁掉图例、坐标轴、比例尺和关键标注
- 未经确认，不调用 AI 生成或重绘科研图片

### 4. 内置备选风格

只有没有本地模板时，才使用内置备选：

| 风格 | 主题色 |
|---|---|
| A 电子杂志 × 电子墨水 | 墨水经典、靛蓝瓷、森林墨、牛皮纸、沙丘 |
| B 瑞士国际主义 | 克莱因蓝 IKB、柠檬黄、柠檬绿、安全橙 |

## 默认格式

- 画布：16:9
- 页数：10 页
- 中文字体：微软雅黑
- 英文与数字：Times New Roman
- 图片：优先 `fit-contain`

典型输出：

```text
输出目录/
├── index.html
├── 组会网页PPT逐页大纲.md
└── images/
```

## 安装

### Codex

将仓库克隆到 Codex skills 目录：

```powershell
git clone https://github.com/<YOUR_GITHUB_USERNAME>/research-group-ppt.git "$HOME\.codex\skills\research-group-ppt"
```

### 依赖

本 Skill 基于 `guizang-ppt-skill` 的网页 PPT 能力封装。请先安装：

```powershell
git clone https://github.com/op7418/guizang-ppt-skill.git "$HOME\.claude\skills\guizang-ppt-skill"
```

## 推荐素材目录

```text
组会汇报/
├── 素材/
│   ├── 模板/
│   │   └── 模板.pptx
│   ├── 研究进展-YYYY-MM-DD.pptx
│   └── images/
│       ├── TEM结果图.jpg
│       ├── SQS结构图.jpg
│       └── vasp光学性能图.jpg
├── index.html              # 可选：已有网页稿
└── 补充资料.docx / pdf     # 可选
```

## 使用方式

在包含科研素材的目录中调用：

```text
调用 research-group-ppt，读取当前目录中的研究进展素材。
优先查找模板.pptx 或名称包含“模板”的 PPTX，以模板作为视觉标准。
如果没有模板，再让我从内置风格和主题色中选择。

内容参考当前目录中的最新研究进展 PPT 和已有 index.html。
必须包含：研究路线、元素分布模型、TEM 结果、VASP 结果、后续计划。
实验数据、公式、单位和专业术语保持原样。
不得编造数值或补写未经素材支持的结论。

先重新整理并输出逐页大纲。等待我确认后，才继续生成网页 PPT。
```

确认大纲后回复：

```text
确认，按此生成
```

## 网页 PPT 功能

生成的网页稿可支持：

- 左右方向键翻页
- `ESC` 打开缩略总览
- `B` 切换静态长页面模式
- 点击证据图放大查看
- URL 锚点定位页码，例如 `index.html#10`

## 文件结构

```text
research-group-ppt/
├── SKILL.md
├── README.md
├── agents/
│   └── openai.yaml
├── references/
│   ├── format-contract.md
│   ├── outline-format.md
│   └── prompt-template.md
└── scripts/
    ├── find-latest-research-progress.ps1
    ├── find-local-presentation-inputs.ps1
    └── validate-research-deck.ps1
```

## 校验内容

生成后会检查：

- 页面数量
- 模板占位符残留
- 本地图片路径
- 科研图片完整展示
- 模板风格一致性
- 字体和标题换行
- 浏览器或 Edge 渲染联系表

## 说明

这个 Skill 不替代科研判断。它负责整理素材、执行格式约束、生成网页汇报并完成基础质量检查；最终结论仍应由研究者确认。

## License

[MIT](LICENSE)
