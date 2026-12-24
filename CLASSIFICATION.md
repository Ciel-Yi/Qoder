# 分级清单：什么可迁移，什么项目专有

## 四级模型

| 级别 | 名称 | 随项目走？ | 换项目 | 换机器 | 存放位置 |
|---|---|---|---|---|---|
| L4 | 个人级（用户级） | 否 | 不用动 | 手工重建 / 账号同步 | Qoder 设置、记忆库 |
| L3 | 通用可迁移层 | 是（复制进项目） | 整份复制 | 整份复制 | `template-base/portable/` |
| L2 | 项目模板层 | 是（内容每项目重写） | 复制结构、改占位符 | 随项目 | `template-base/project/` → 项目根 |
| L1 | 项目专有产物 | 是（只属于该项目） | 不可迁移 | 随项目仓库 | 项目内各处 |

判定口诀：**换个项目还成立 → L3；结构一样但内容不同 → L2；只对本项目有意义 → L1；只对你个人有意义 → L4。**

---

## L4 个人级（不进模板仓库）

| 内容 | 存放位置 | 说明 |
|---|---|---|
| 记忆（偏好、习惯、个人踩坑） | Qoder 记忆库 | 不进 git；换机器按 `portable/memory-seed.md` 重新交代 |
| IDE 设置（模型、信任目录、权限、快捷键） | Qoder 本机设置 | 按需重配 |
| 账号凭据、登录态 | Qoder 账号 / 系统凭据库 | 绝不写进任何文件或仓库 |

## L3 通用可迁移层（`portable/`，整份复制）

| 文件 | 作用 | 放到新项目的哪里 |
|---|---|---|
| `AGENTS.portable.md` | 通用工程约定片段（先方案后代码、小步交付、没跑过不算完成等） | 追加进项目根 `AGENTS.md` 的「通用工程约定」 |
| `rules/git-workflow.md` | git 提交/回滚/push 的行为约定（提交由人触发、不改写历史） | `.qoder/rules/` |
| `rules/verify-first.md` | "没跑过不算完成"（常驻） | `.qoder/rules/` |
| `rules/safety.md` | 删除/覆盖/破坏性操作前确认 | `.qoder/rules/` |
| `skills/spec-driven/SKILL.md` | 需求 → 规格 → 实现 → 验证 的标准流程 | `.qoder/skills/` |
| `skills/verify-change/SKILL.md` | 一次改动的验证方法与证据要求 | `.qoder/skills/` |
| `commands/plan.md` | `/plan`：只出方案不改代码 | `.qoder/commands/` |
| `commands/verify.md` | `/verify`：按项目约定执行验证并出证据 | `.qoder/commands/` |
| `commands/commit.md` | `/commit`：检查改动、生成提交信息、确认后提交 | `.qoder/commands/` |
| `commands/review.md` | `/review`：独立视角评审当前改动 | `.qoder/commands/` |
| `prompts/code-review.prompt.md` | 可派给 CodeReview 子代理或粘贴使用的评审提示词 | 参考使用，不必落盘 |
| `memory-seed.md` | 建议写入"用户记忆"的条目（L4 的迁移载体） | 发给 Qoder 逐条记住 |
| `scripts/init-project.ps1` | 脚手架脚本 | 留在模板仓库运行 |

## L2 项目模板层（`project/`，结构复制、内容重写）

| 模板文件 | 生成到新项目 | 必须改什么 |
|---|---|---|
| `AGENTS.md` | `AGENTS.md` | 全部 `{{占位符}}`：项目描述、技术栈、命令、目录、项目硬约束 |
| `.gitignore` | `.gitignore` | 按语言增删（模板已覆盖 Python/Node/通用凭据） |
| `docs/specs/000-TEMPLATE.md` | 保留作规格模板 | 每次新需求复制一份并递增编号 |
| `.qoder/rules/project-rules.md` | `.qoder/rules/project-rules.md` | 填项目专有的 3-8 条可验证硬约束 |
| `.qoder/wiki_plan.yaml` | `.qoder/wiki_plan.yaml` | 调整 Repo Wiki 的读者、重点与页面清单 |

## L1 项目专有产物（绝不放进模板）

| 内容 | 位置 | 迁移方式 |
|---|---|---|
| 业务代码与测试 | `src/`、`tests/`、`expense/` 等 | 随 git 仓库走 |
| 项目工具脚本 | `tools/`、`apps/` | 随仓库走；是否通用由你逐个判断，通用的抽出来升级为 L3 |
| 已确认的需求规格 | `docs/specs/NNN-*.md` | 随仓库走 |
| 项目文档摘要/提取文本 | `docs/digest/`、`docs/_extract/` | 可重新生成，一般不进 git |
| Repo Wiki 生成物 | `.qoder/repowiki/` | **不迁移**：仓库 + `wiki_plan.yaml` 可重新生成 |
| 日志、缓存、构建产物 | `logs/`、`__pycache__/`、`dist/` | 忽略，不迁移 |
| 第三方资料包（手册 PDF、SDK、ISO） | 任意资料目录 | 不进 git，按需重新下载（曾出现 37GB 案例） |
| 含本地绝对路径的文件 | 任意 | 迁移前替换路径或改为相对路径 |

## 绝不迁移 / 绝不提交

- `.env`、密钥文件（`*.key`、`*.pem`）、token、cookie、账号密码
- `node_modules/`、`.venv/`、`__pycache__/`、`.pytest_cache/`
- 个人机器路径写死的配置（换机器即失效）

## 新东西该放哪一级？

| 你写下了什么 | 归到哪 |
|---|---|
| "解释讲人话、命令用 PowerShell" | L4 记忆 |
| "提交前必须跑测试、没跑过不算完成" | L3 `portable/rules/` |
| "怎么做一次发布 / 怎么写迁移脚本" | L3 `portable/skills/` |
| "项目用 FastAPI，测试命令是 pytest -q" | L2 项目 `AGENTS.md` |
| "这个仓库的目录结构、模块职责" | L2 项目 `AGENTS.md` + L1 生成的 Repo Wiki |
| "这个项目禁止直接写生产库" | L2 `.qoder/rules/project-rules.md` |
| "这个功能的行为与接口" | L1 `docs/specs/NNN-*.md` |
