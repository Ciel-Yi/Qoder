---
description: 检查改动、按原子提交拆分并生成规范提交信息，确认后提交
---

1. 执行 `git status` 与 `git diff --stat`，列出全部改动文件。
2. 判断是否应拆成多个原子提交；若是，给出拆分方案（哪些文件一组、每组对应一个信息）。
3. 为每个提交生成 Conventional Commits 信息（`type(scope): 主题`，正文说明改了什么、为什么）。
4. 把拆分方案和提交信息给我确认；**确认前不要 `git add` / `git commit`**。
5. 确认后执行提交；Windows PowerShell 下中文信息先写 UTF-8 文件再用 `git commit -F`，防止乱码。
6. 未经明确要求不 push、不改写已有历史。
