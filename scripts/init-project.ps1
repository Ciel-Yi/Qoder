#Requires -Version 5.1
<#
.SYNOPSIS
  用 template-base 模板基座创建一个新项目骨架。
.EXAMPLE
  powershell -ExecutionPolicy Bypass -File scripts\init-project.ps1 -Target "C:\path\new-app" -Name "new-app"
#>
param(
    [Parameter(Mandatory = $true)][string]$Target,
    [Parameter(Mandatory = $true)][string]$Name
)

$ErrorActionPreference = "Stop"
$base = Split-Path -Parent $PSScriptRoot
$projectDir = Join-Path $base "project"
$portableDir = Join-Path $base "portable"

if (-not (Test-Path $projectDir) -or -not (Test-Path $portableDir)) {
    throw "模板目录不完整，请在 template-base 目录内运行此脚本"
}

# 0) 目标目录检查
if (Test-Path $Target) {
    if (Get-ChildItem -Force $Target | Select-Object -First 1) {
        throw "目标目录已存在且非空: $Target"
    }
    Remove-Item -Force $Target
}
New-Item -ItemType Directory -Path $Target -Force | Out-Null

# 1) L2 项目模板 → 新项目
Copy-Item -Path (Join-Path $projectDir "*") -Destination $Target -Recurse -Force
Copy-Item -Path (Join-Path $projectDir ".gitignore") -Destination (Join-Path $Target ".gitignore") -Force

# 2) L3 可迁移层 → 新项目 .qoder/
$qoder = Join-Path $Target ".qoder"
foreach ($sub in @("rules", "commands", "skills", "prompts")) {
    New-Item -ItemType Directory -Path (Join-Path $qoder $sub) -Force | Out-Null
}
Copy-Item -Path (Join-Path $portableDir "rules\*")    -Destination (Join-Path $qoder "rules")    -Recurse -Force
Copy-Item -Path (Join-Path $portableDir "commands\*") -Destination (Join-Path $qoder "commands") -Recurse -Force
Copy-Item -Path (Join-Path $portableDir "skills\*")   -Destination (Join-Path $qoder "skills")   -Recurse -Force
Copy-Item -Path (Join-Path $portableDir "prompts\*")  -Destination (Join-Path $qoder "prompts")  -Recurse -Force

# 3) 通用约定拼进 AGENTS.md，替换项目名占位符
$agentsPath = Join-Path $Target "AGENTS.md"
$portableMd = Get-Content (Join-Path $portableDir "AGENTS.portable.md") -Raw -Encoding UTF8
$agents = Get-Content $agentsPath -Raw -Encoding UTF8
$merged = $agents.Replace("{{PROJECT_NAME}}", $Name).TrimEnd() + "`n`n" + $portableMd.TrimEnd() + "`n"
[System.IO.File]::WriteAllText($agentsPath, $merged, (New-Object System.Text.UTF8Encoding($false)))

# 4) git 初始化并首次提交（信息用 ASCII，避免终端编码问题）
Push-Location $Target
try {
    git init -b main | Out-Null
    git add -A
    git commit -m "chore: init project skeleton from template-base" | Out-Null
    $log = git log --oneline -1
} finally {
    Pop-Location
}

Write-Host "已创建: $Target"
Write-Host "首次提交: $log"
Write-Host ""
Write-Host "下一步："
Write-Host "  1) 编辑 $Target\AGENTS.md，填完所有 {{占位符}}"
Write-Host "  2) 编辑 $Target\.qoder\rules\project-rules.md，写 3-8 条项目硬约束"
Write-Host "  3) 用 Qoder 打开该目录，新会话问：这个项目有什么约定？做得到说明 AGENTS.md 生效"
Write-Host "  4) 可选：改 .qoder\wiki_plan.yaml 后生成 Repo Wiki"
Write-Host "  5) 新需求：/plan -> 规格 -> 实现 -> /verify -> /commit -> /review"
