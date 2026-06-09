# English Intensive Reading Workflow

一个面向 IELTS、外企实习表达和 communication 学习的外刊精读工作流。

这个项目用于固化一套可长期复用的流程：每周选取一篇中长篇外刊，整理为结构清晰、排版美观的飞书精读文档，并沉淀可迁移到雅思写作/口语和职场沟通中的词汇、词组、句式与观点。

## What This Workflow Does

- 按固定标准筛选适合精读的英文文章。
- 生成飞书 Docx XML 格式的精读文档。
- 保留原文链接，整理英文精读笔记和中文理解。
- 提炼词汇、词组、句式、IELTS 观点和外企表达迁移。
- 支持后续在飞书文档中评论，再按评论迭代修改。

## Article Selection

默认选文长度：

- 推荐：1000-1800 词
- 最低：不低于 800 词
- 上限：一般不超过 2200 词

优先主题：

- 日常生活 / 个人成长
- 经济商业 / 职场
- AI / 科技社会
- 社会观察 / 公共议题
- 语言表达 / 沟通能力

避免：

- 过短资讯
- 纯新闻快讯
- 低信息密度列表文
- 过度学术论文
- 没有明确观点的泛泛评论

## Document Structure

每篇精读文档默认包含：

1. 文章梗概
2. 英文精读与中文理解
3. 值得学习的词汇
4. 值得积累的词组
5. 值得模仿的句式
6. 雅思可用观点 / 表达迁移

## Current Feishu Setup

当前工作流默认使用新飞书账号配置：

- CLI profile: `dodo-feishu-new`
- 默认知识库入口：`https://qcnlgw1a7y0m.feishu.cn/wiki/GgYfwmDhIiorKYk4VsHcbtF7nQh`

不要把飞书 App Secret、授权 token、二维码、临时登录 JSON 上传到 GitHub。

## Weekly Rhythm

当前建议节奏：

- 每周三上午 10:00 提醒开始外刊精读。
- 先由用户确认文章或类别。
- 确认后生成飞书文档草稿。
- 用户在飞书里评论。
- 只有用户明确说“帮我改”或“同步到飞书”时，才修改文档。

## Example

示例文档见：

- `examples/0608-ai-bottalk.xml`

这篇示例基于 Fast Company 文章：

`AI is teaching us to speak like bots, and it's a problem`

## Repository Layout

```text
.
├── README.md
├── docs/
│   ├── article-selection.md
│   ├── feishu-setup.md
│   └── workflow.md
├── examples/
│   └── 0608-ai-bottalk.xml
├── prompts/
│   └── weekly-reading.md
├── scripts/
│   └── create-feishu-doc.sh
├── templates/
│   └── intensive-reading.xml
└── .gitignore
```

