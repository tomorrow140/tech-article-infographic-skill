---
name: tech-article-infographic
description: Generate Chinese hand-drawn technical article infographics for blogs, WeChat, Xiaohongshu, Feishu docs, and explainer posts. Use when the user asks to turn technical content, tables, frameworks, architecture notes, agent/AI concepts, or article sections into a visual diagram in the Harness/Loop Engineering illustration style, including requests like “技术文章生图”, “像 Harness 那组图”, “中文手绘解释图”, or “把这段做成图”.
---

# 技术文章生图 Skill

## Overview
Use this skill to turn technical article content into a Chinese hand-drawn explainer image. Match the Harness/Loop Engineering visual language: warm off-white paper, black hand-drawn lines, rounded boxes or tables, pastel highlights, doodle icons, readable Chinese labels, and concise technical terms.

## Workflow
1. Clarify the visual unit.
   - Choose one idea per image: comparison table, architecture map, loop, decision tree, component matrix, timeline, or metaphor.
   - If the source is dense, split it into multiple images instead of forcing all text into one graphic.

2. Extract visual content.
   - Identify title, subtitle, 3-7 key blocks, relationships/arrows, and any product/framework columns.
   - Keep source meaning; do not add unsupported claims.
   - Translate explanatory text into concise Chinese.
   - Preserve technical terms when clarity is better: Agent, LLM, Harness, Loop Engineering, Codex app, Claude Code, MCP, Git worktree, Prompt, Token, TOML, Markdown, Linear.

3. Build the image prompt.
   - Use the style prompt in `references/style-guide.md`.
   - If the user provided a screenshot/table, treat it as content reference and redesign it as a hand-drawn Chinese infographic.
   - Ask imagegen for exact readable Chinese. Prefer short cell text over long sentences.

4. Generate with imagegen.
   - Use built-in imagegen by default.
   - No watermark unless user explicitly asks.
   - Save the chosen output into the project, for example `images/<topic>/<slug>-cn.png`.
   - Keep the generated original in `~/.codex/generated_images/`.

5. Validate visually.
   - Open the saved image.
   - Check Chinese text for garbling, missing characters, wrong technical terms, crop, overlap, and tiny unreadable text.
   - If any key text is wrong, regenerate with shorter wording for the problematic cell or label.

## Style Requirements
- Wide 16:9 or article-friendly horizontal image unless user asks otherwise.
- Warm cream paper background with subtle texture.
- Hand-drawn black linework, rounded rectangles, simple doodle icons.
- Soft pastel highlights: pale blue, green, yellow, purple, peach.
- Clean spacing and large readable Chinese text.
- Minimal decorative elements.
- No unrelated characters, logos, or extra claims.
- No watermark by default.

## Text Rules
- Use concise Chinese for explanatory text.
- Keep row and cell labels short.
- Avoid dense paragraph text inside image cells.
- Preserve source facts and numbers.
- Check sensitive Chinese characters after generation, especially “插”, “辑”, “器”, “验”, “状态”, “上下文”.

## Common Layouts
- Component table: 4 columns, 4-8 rows, icon in first column.
- Loop diagram: circular arrows, 5-7 steps, stop conditions in a side box.
- Architecture stack: layered boxes from model to tools to product surface.
- Decision tree: question nodes with trade-off labels.
- Metaphor diagram: one clear analogy, labels around the scene.

## Resources
- Style guide and reusable prompt: `references/style-guide.md`
- Style reference image: `assets/style-reference.png`
