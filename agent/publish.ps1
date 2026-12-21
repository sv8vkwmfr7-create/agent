<#
.SYNOPSIS
    一键把本仓库发布到 GitHub：创建仓库（若不存在）→ 推送代码 → 创建 Release → 上传预编译包。

.DESCRIPTION
    在「有网络」的本机 PowerShell 里运行。Git 推送使用本机凭据管理器。
    GitHub API 令牌通过隐藏输入提示读取。

.EXAMPLE
    .\publish.ps1
#>
param(

    [string]$RepoOwner = "sv8vkwmfr7-create",
    [string]$RepoName  = "agent",
    [string]$Branch    = "master",
    [string]$ZipPath   = "..\DeepSeekHarness-win64.zip",
    [string]$TagName   = "v1.0.3",
    [string]$ReleaseName = "DeepSeek Harness 桌面版 v1.0.3"
)

$ErrorActionPreference = "Stop"
if (-not [IO.Path]::IsPathRooted($ZipPath)) { $ZipPath = Join-Path $PSScriptRoot $ZipPath }
if (-not (Test-Path -LiteralPath $ZipPath -PathType Leaf) -or (Get-Item -LiteralPath $ZipPath).Length -eq 0) {
    throw "Missing or empty release archive: $ZipPath"
}
$secret = Read-Host "GitHub API token" -AsSecureString
$credential = [PSCredential]::new("github", $secret)
$api     = "https://api.github.com"
$headers = @{
    Authorization = "Bearer $($credential.GetNetworkCredential().Password)"
    Accept        = "application/vnd.github+json"
    "User-Agent"  = "dsh-publish-script"
}
$full = "$RepoOwner/$RepoName"

# 1) 确保仓库存在
$repoExists = $false
try {
    Invoke-RestMethod -Uri "$api/repos/$full" -Headers $headers -Method Get | Out-Null
    $repoExists = $true
    Write-Host "[1/4] 仓库已存在: $full"
} catch {
    $code = $_.Exception.Response.StatusCode
    if ($code -eq 404) {
        Write-Host "[1/4] 仓库不存在，正在创建 $full ..."
        $body = @{
            name        = $RepoName
            description = "DeepSeek Harness 桌面版（Windows）— 蓝鲸图标 + Ctrl+Alt+D 快捷键，自带 Node，解压即用，自动更新"
            private     = $false
        } | ConvertTo-Json
        Invoke-RestMethod -Uri "$api/user/repos" -Headers $headers -Method Post -Body $body -ContentType "application/json" | Out-Null
        Write-Host "[1/4] 仓库已创建"
    } else {
        throw
    }
}

# 2) 推送代码
$remote = "https://github.com/$full.git"
git -C $PSScriptRoot push $remote "HEAD:refs/heads/$Branch"
if ($LASTEXITCODE -ne 0) { throw "Git push failed. Check credentials and branch history." }
Write-Host "[2/4] 推送完成"

# 3) 创建 Release
Write-Host "[3/4] 创建 Release $TagName ..."
$relBody = @{
    target_commitish = $Branch
    tag_name   = $TagName
    name       = $ReleaseName
    body       = "预编译桌面版，含 Node 运行时，解压即用。下载与使用见 README。热键 Ctrl+Alt+D，蓝鲸图标。"
    draft      = $false
    prerelease = $false
} | ConvertTo-Json
$rel = Invoke-RestMethod -Uri "$api/repos/$full/releases" -Headers $headers -Method Post -Body $relBody -ContentType "application/json"
Write-Host "[3/4] Release 已创建: $($rel.html_url)"

# 4) 上传附件

$fn = Split-Path $ZipPath -Leaf
$uploadUrl = $rel.upload_url -replace "\{\?.*\}", "?name=$([uri]::EscapeDataString($fn))"
Write-Host "[4/4] 上传附件 $fn ($([math]::Round((Get-Item $ZipPath).Length/1MB, 1)) MB) ..."
Invoke-RestMethod -Uri $uploadUrl -Headers $headers -Method Post -InFile $ZipPath -ContentType "application/zip" | Out-Null
Write-Host "[4/4] 附件已上传"

Write-Host ""
Write-Host "✅ 完成！仓库地址: https://github.com/$full"
Write-Host "   下载页面:      https://github.com/$full/releases"
