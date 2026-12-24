---
trigger: model_decision
description: 当任务涉及 git 提交、分支、合并、回滚、push 或改写历史时生效
---

- 提交由用户触发：未明确要求不得 `git add` / `git commit` / `git push`。
- 不改写共享历史：不 rebase/amend 已推送的提交，不 `push --force`（除非用户明确指定分支与后果）。
- 不可逆操作（`reset --hard`、`clean -f`、`checkout --` 丢弃改动、删分支）必须先说明影响并获确认。
- 做任何提交前先 `git status`；发现用户已有未提交改动，先问清（stash / 提交 / 取消），不要覆盖。
- 一个提交只做一件事；信息用 Conventional Commits（`type(scope): 主题`，正文说清改了什么、为什么）。
- 提交前检查 .gitignore：凭据（.env、*.key、*.pem、token）、缓存、日志、构建产物不得入库，发现被暂存要指出。
- 不修改 git config。
- Windows PowerShell 下含中文的提交信息：先写 **UTF-8 无 BOM** 文件再 `git commit -F 文件`（PowerShell 5 的 `Set-Content/Out-File -Encoding UTF8` 会带 BOM，使提交信息首字乱码；应改用 `[IO.File]::WriteAllText(path, text, (New-Object System.Text.UTF8Encoding($false)))`）。
