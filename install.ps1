# Global Thinking Engine - one-click installer for Windows PowerShell
# Usage:
#   irm https://raw.githubusercontent.com/Gerson369/global-thinking-engine/main/install.ps1 | iex
# Custom target directory:
#   $env:SKILL_DIR = "C:\path\to\skills"; .\install.ps1

$ErrorActionPreference = "Stop"
$ProgressPreference = "SilentlyContinue"

$Repo = "Gerson369/global-thinking-engine"
$SkillName = "thinking-engine"
$Version = if ($env:SKILL_VERSION) { $env:SKILL_VERSION } else { "v6.0.0" }

# Resolve skills directory: env override > CODEX_HOME > ~\.codex\skills
if ($env:SKILL_DIR) {
    $TargetDir = Join-Path $env:SKILL_DIR $SkillName
} elseif ($env:CODEX_HOME) {
    $TargetDir = Join-Path (Join-Path $env:CODEX_HOME "skills") $SkillName
} else {
    $TargetDir = Join-Path (Join-Path $env:USERPROFILE ".codex\skills") $SkillName
}

Write-Host "==> Global Thinking Engine $Version installer"

# TLS for older PowerShell versions
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

# Resolve download URL: pinned version first, then latest release
$Headers = @{ "User-Agent" = "gte-installer" }
$Url = $null
foreach ($Api in @("tags/$Version", "latest")) {
    try {
        $Rel = Invoke-RestMethod -Uri "https://api.github.com/repos/$Repo/releases/$Api" -Headers $Headers
        $Asset = $Rel.assets | Where-Object { $_.name -like "*$SkillName*.zip" } | Select-Object -First 1
        if ($Asset) { $Url = $Asset.browser_download_url; break }
    } catch { continue }
}
if (-not $Url) {
    Write-Error "Could not resolve a release asset URL. Visit https://github.com/$Repo/releases"
}

Write-Host "==> Downloading $Url"
$ZipPath = Join-Path $env:TEMP "$SkillName-$Version.zip"
Invoke-WebRequest -Uri $Url -OutFile $ZipPath -UseBasicParsing

Write-Host "==> Extracting and verifying package layout"
$ExtractDir = Join-Path $env:TEMP "$SkillName-install-$PID"
if (Test-Path $ExtractDir) { Remove-Item $ExtractDir -Recurse -Force }
Expand-Archive -Path $ZipPath -DestinationPath $ExtractDir -Force

$SkillRoot = Join-Path $ExtractDir $SkillName
if (-not (Test-Path (Join-Path $SkillRoot "SKILL.md"))) {
    Write-Error "ZIP does not contain a single '$SkillName\' root directory with SKILL.md."
}

Write-Host "==> Installing to $TargetDir"
$Parent = Split-Path $TargetDir -Parent
if (-not (Test-Path $Parent)) { New-Item -ItemType Directory -Path $Parent -Force | Out-Null }
if (Test-Path $TargetDir) { Remove-Item $TargetDir -Recurse -Force }
Copy-Item -Path $SkillRoot -Destination $TargetDir -Recurse

Remove-Item $ExtractDir -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item $ZipPath -Force -ErrorAction SilentlyContinue

$Ver = if (Test-Path (Join-Path $TargetDir "VERSION")) { Get-Content (Join-Path $TargetDir "VERSION") -Raw } else { "unknown" }
Write-Host ""
Write-Host "Done. Global Thinking Engine $($Ver.Trim()) installed at:"
Write-Host "  $TargetDir"
Write-Host ""
Write-Host "If your host uses a different skills directory, re-run with:"
Write-Host '  $env:SKILL_DIR = "C:\path\to\skills"; .\install.ps1'
Write-Host "Then invoke with: `$thinking-engine"
