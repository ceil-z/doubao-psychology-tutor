<#
.SYNOPSIS
  一键安装《心理学基础（第2版）》豆包 Skill 到本地技能目录。
.DESCRIPTION
  从 GitHub 下载 ceil-z/doubao-psychology-tutor 仓库，把 psychology-foundation-tutor
  文件夹（含 SKILL.md 与 references/）复制到目标技能目录（默认 ~\.doubao\skills）。
.PARAMETER TargetDir
  技能安装到的父目录，默认 $env:USERPROFILE\.doubao\skills
.EXAMPLE
  .\install.ps1
  .\install.ps1 -TargetDir "D:\doubao\skills"
#>
param(
    [string]$TargetDir = "$env:USERPROFILE\.doubao\skills",
    [string]$Repo = "ceil-z/doubao-psychology-tutor",
    [string]$Branch = "main"
)

$ErrorActionPreference = "Stop"
$skillName = "psychology-foundation-tutor"
$dest = Join-Path $TargetDir $skillName
$tmp = Join-Path $env:TEMP "doubao-psychology-tutor-repo"

Write-Host "==> 下载仓库 $Repo@$Branch ..."

$git = Get-Command git -ErrorAction SilentlyContinue
$cloned = $false
if ($git) {
    try {
        if (Test-Path $tmp) { Remove-Item $tmp -Recurse -Force }
        & git clone --depth 1 --branch $Branch "https://github.com/$Repo.git" $tmp *> $null
        $cloned = (Test-Path (Join-Path $tmp $skillName))
    } catch {
        $cloned = $false
    }
}

if (-not $cloned) {
    Write-Host "==> git 不可用，改用 zip 下载 ..."
    $zip = Join-Path $env:TEMP "doubao-psychology-tutor.zip"
    $url = "https://codeload.github.com/$Repo/zip/refs/heads/$Branch"
    Invoke-WebRequest -Uri $url -OutFile $zip -UseBasicParsing
    if (Test-Path $tmp) { Remove-Item $tmp -Recurse -Force }
    Expand-Archive -Path $zip -DestinationPath $tmp -Force
    $inner = Get-ChildItem -Path $tmp -Directory |
        Where-Object { Test-Path (Join-Path $_.FullName $skillName) } |
        Select-Object -First 1
    if ($inner) { $tmp = $inner.FullName }
}

$src = Join-Path $tmp $skillName
if (-not (Test-Path $src)) { throw "未找到 $skillName 目录，安装失败。" }

Write-Host "==> 复制到 $dest ..."
New-Item -ItemType Directory -Force -Path $TargetDir | Out-Null
if (Test-Path $dest) { Remove-Item $dest -Recurse -Force }
Copy-Item -Path $src -Destination $dest -Recurse

Write-Host ""
Write-Host "[OK] 安装完成。Skill 位置: $dest"
Write-Host ""
Write-Host "文件清单:"
Get-ChildItem -Recurse -File $dest | ForEach-Object {
    Write-Host ("  " + $_.FullName.Replace($dest, ""))
}
Write-Host ""
Write-Host "下一步：在豆包中导入该文件夹（或将此目录设为豆包技能目录），"
Write-Host "或直接把下面这段发给豆包联网加载："
Write-Host ""
Write-Host "  请加载并启用 $dest 下的 SKILL.md 及其 references/ 全部文件，作为普通心理学课程助教使用。"
