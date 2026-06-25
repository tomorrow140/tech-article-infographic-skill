# 技术文章生图 Prompt Pack

这是一个通用的“技术文章生图”提示词包，用来把技术文章、框架对比、Agent/AI 概念和架构说明生成中文手绘解释图。

它可以在 Codex 里作为 Skill 使用，也可以在 Claude Code、OpenClaw 或其他支持自定义提示词/技能/知识库的 Agent 中使用。

适合这些场景：
- 公众号技术文章配图
- 小红书科普图
- 飞书文档解释图
- Agent、LLM、Loop、Harness、MCP 等概念图
- 框架对比表、流程图、架构图、决策树

默认风格：
- 米白纸张背景
- 黑色手绘线条
- 圆角框和表格
- 柔和高亮色
- 简短中文标签
- 保留必要技术英文
- 默认不加水印

## 最简单的用法

打开这个文件，把里面的提示词复制到你正在使用的 Agent 里：

```text
universal-prompt.md
```

然后把你的文章段落、表格或截图发给 Agent，让它按这套风格生成图片。

## 安装到 Codex

如果你使用 Codex，可以运行：

```bash
./install.sh --target codex
```

脚本会把 `tech-article-infographic/` 复制到：

```bash
~/.codex/skills/tech-article-infographic
```

如果本地设置了 `CODEX_HOME`，则会安装到：

```bash
$CODEX_HOME/skills/tech-article-infographic
```

## 安装到其他 Agent

不同 Agent 的“技能目录”名称和机制不一样。这个包不强行假设 Claude Code、OpenClaw 或其他工具的目录结构。

你可以把整个提示词包复制到任意目录：

```bash
./install.sh --dest ~/agent-prompts/tech-article-infographic
```

然后在你的 Agent 里引用或复制：

```text
universal-prompt.md
tech-article-infographic/references/style-guide.md
tech-article-infographic/assets/style-reference.png
```

如果你的 Agent 支持自定义 Skill、project memory、rules、commands 或 knowledge base，可以把 `universal-prompt.md` 的内容放进去。

## 使用示例

```text
请使用“技术文章生图”风格，把这段内容生成一张中文手绘解释图。
```

```text
请参考 style-reference.png 的风格，把这张表改成公众号可用的中文手绘信息图。
```

```text
生成一张解释 Loop 工作机制的图，米白背景、手绘线条、圆角框，风格像 Harness 那组图。
```

## 包内文件

```text
universal-prompt.md
install.sh
README.md
tech-article-infographic/
├── SKILL.md
├── agents/openai.yaml
├── assets/style-reference.png
└── references/style-guide.md
```

## 说明

这个包只包含提示词、风格指南和参考图，不包含图片生成服务本身。实际出图仍依赖你所使用的 Agent 或图像生成工具。
