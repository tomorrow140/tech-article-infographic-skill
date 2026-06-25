# 技术文章生图风格指南

## Base Prompt
Use case: infographic-diagram

Asset type: Chinese hand-drawn explainer image for a technical article

Primary request: Create a Chinese infographic from the provided technical content. Preserve the source meaning and redesign it in the same visual style as the Agent Harness / Loop Engineering illustrations.

Style: warm off-white paper background, hand-drawn black lines, rounded boxes, clean table or diagram layout, simple doodle icons, soft pastel highlights, readable Chinese labels, no watermark.

Composition: wide 16:9 unless requested otherwise. Keep text large, avoid crowded cells, leave margins.

Text: concise Chinese, preserve technical terms when useful. Ensure all Chinese characters are correct and readable.

Avoid: garbled text, cropped labels, tiny text, extra claims, decorative clutter, watermarks.

## Prompt Template
Use this template when calling imagegen:

```text
Use case: infographic-diagram
Asset type: <where image will be used>
Primary request: Generate a Chinese hand-drawn infographic for this technical article section: <content>.

Style constraints:
- Warm off-white paper background with subtle texture.
- Hand-drawn black linework and rounded boxes.
- Soft pastel highlights.
- Simple doodle icons that match each concept.
- Clear Chinese text, no garbled characters.
- No watermark.

Layout:
- <table / loop / stack / decision tree / metaphor>

Title: <Chinese title>
Subtitle: <optional>

Content blocks:
1. <label>: <short Chinese explanation>
2. <label>: <short Chinese explanation>
3. <label>: <short Chinese explanation>

Bottom note: <one-sentence takeaway>

Quality requirements:
- Keep source meaning.
- Do not add unsupported claims.
- Preserve technical terms: <terms>
- Avoid crowded text and crop.
```

## Wording Tips
- Split dense articles into multiple images.
- For tables, keep each cell under one short sentence.
- Use “作用：...” for component rows.
- Use “风险：...” and “应对：...” for trade-off diagrams.
- Use direct statements and avoid template contrast phrasing when the direct version is clearer.
