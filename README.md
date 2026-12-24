# template-base — Qoder AI 开发模板基座

一套可迁移的 AI 开发环境底座：把与项目无关的规则、技能、命令、约定打包成 `portable/`，
再配一套新项目要填写的 `project/` 模板和一个脚手架脚本。
开新项目时 3 分钟即可进入标准开发流程；换机器或换项目时整份复制即可。

## 目录结构

```
template-base/
├── README.md              ← 你正在看的文件
├── CLASSIFICATION.md      ← 全量分级清单：什么可迁移、什么项目专有
├── portable/              ← 【L3 可迁移】与项目无关，直接复制到任意项目
│   ├── AGENTS.portable.md      通用工程约定片段（拼进新项目 AGENTS.md）
│   ├── rules/                  通用规则（git / 验证 / 安全）
│   ├── skills/                 通用技能（spec 驱动、验证改动）
│   ├── commands/               通用命令（/plan /verify /commit /review）
│   ├── prompts/                可复用提示词（Code Review）
│   └── memory-seed.md          应写入"用户记忆"的条目清单（L4 参考）
├── project/               ← 【L2 模板】结构通用、内容每个项目重写
│   ├── AGENTS.md               项目说明书（含 {{占位符}}）
│   ├── .gitignore
│   ├── docs/specs/000-TEMPLATE.md   需求规格模板
│   └── .qoder/
│       ├── rules/project-rules.md   项目专有规则占位
│       └── wiki_plan.yaml           Repo Wiki 生成规划示例
└── scripts/
    └── init-project.ps1   ← 一键脚手架：复制模板 → 拼装 → git 初始化
```

## 四级分类（先看这个，详见 CLASSIFICATION.md）

| 级别 | 名称 | 随项目走 | 换项目 | 换机器 | 例子 |
|---|---|---|---|---|---|
| L4 | 个人级（用户级） | 否 | 不用动 | 按 memory-seed 重建 | 记忆、IDE 设置、权限 |
| L3 | 通用可迁移层 `portable/` | 是（复制进项目） | 整份复制 | 整份复制 | 通用规则/技能/命令 |
| L2 | 项目模板层 `project/` | 是（每项目重写内容） | 复制结构后改内容 | 随项目 | AGENTS.md、规格模板 |
| L1 | 项目专有产物 | 是（只属于本项目） | 不可迁移 | 随项目仓库 | 业务代码、测试、docs |

一句话判定：**换个项目还成立 → L3；换个项目不成立但结构一样 → L2；只对这个项目有意义 → L1；只对你个人有意义 → L4。**

## 开新项目

### 方式 A：脚本（推荐）

```powershell
cd C:\Users\24801\Desktop\cgn\code\Qoder\template-base
powershell -ExecutionPolicy Bypass -File scripts\init-project.ps1 -Target "C:\path\to\new-app" -Name "new-app"
```

脚本会：复制 `project/` 模板 → 复制 `portable/` 进 `.qoder/` → 把通用约定拼进 `AGENTS.md` → `git init` 并完成首次提交。

### 方式 B：手动

1. 复制 `project/` 下全部内容（含隐藏的 `.gitignore`）到新项目根目录
2. `portable/rules/*` → 新项目 `.qoder/rules/`；`portable/commands/*` → `.qoder/commands/`；`portable/skills/*` → `.qoder/skills/`
3. 把 `portable/AGENTS.portable.md` 的内容追加到新项目 `AGENTS.md` 的「通用工程约定」一节
4. 填 `AGENTS.md` 里的 `{{占位符}}` 与 `.qoder/rules/project-rules.md`
5. `git init -b main; git add -A; git commit`
6. Qoder 打开新项目 → 新会话测试："这个项目是做什么的？有什么约定？"
7. 可选：先改 `.qoder/wiki_plan.yaml` 再生成 Repo Wiki

## 换机器 / 换账号迁移清单

1. 带走 `template-base/`（模板本体）和每个业务项目的 git 仓库
2. 重装 Qoder 后，按 `portable/memory-seed.md` 逐条把记忆重新交代一遍
3. 按需重建 IDE 设置（模型、信任目录、权限）
4. Repo Wiki 生成物不用带：有仓库 + `wiki_plan.yaml` 就能重新生成
5. 不要带走的东西见 `CLASSIFICATION.md` 末尾

## 升级模板

- 改进只改 `template-base/` 里的 `portable/` 或 `project/`；已建项目按需手工同步复制
- 项目里产出的专有内容（L1/L2 已填内容）**不要回写模板**
- 规则 `trigger` 可用值随 Qoder 版本略有差异（`always_on` / `model_decision` / 手动 / 按文件），导入后可在 Qoder 规则面板确认是否被识别
- 维护 `scripts/init-project.ps1` 时要保持 **UTF-8 with BOM** 编码（PowerShell 5.1 读无 BOM 的中文脚本会乱码）；占位符用 ASCII（如 `{{PROJECT_NAME}}`）避免编码问题

## 练习与强化闭环（本地练习场）

`qoder-demo/` 这类本地练习场不推远端，只用来跑流程、暴露问题，再把通用收获回灌模板：

1. 把 `portable/` 同步进练习项目 `.qoder/`（规则/命令/技能/提示词），`AGENTS.portable.md` 拼进练习项目 `AGENTS.md`
2. 按 `/plan` → 写规格 → 实现 → `/verify` → `/commit` → `/review` 完整做一遍
3. 结束执行 `/retro`：暴露的问题按 L3/L2/L4 定层，**只把通用部分回写 `template-base/portable/`**
4. 改完 `template-base`：`git push origin main` + `git push gitee main`（双远端同时更新）
5. 把模板变更同步回练习项目，开启下一轮练习
