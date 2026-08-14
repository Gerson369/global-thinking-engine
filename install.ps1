# Global Thinking Engine - one-click installer for Windows PowerShell
#
# Usage:
#   irm https://raw.githubusercontent.com/Gerson369/global-thinking-engine/main/install.ps1 | iex
#
# Environment variables:
#   SKILL_DIR      Custom skills directory (highest priority; skill goes to $SKILL_DIR\thinking-engine)
#   CODEX_HOME     Codex home directory (skill goes to $CODEX_HOME\skills\thinking-engine)
#                  Priority: SKILL_DIR > CODEX_HOME > ~\.codex\skills
#   SKILL_VERSION  Exact version tag to install, e.g. v6.0.0. If set, the script installs
#                  ONLY that version and errors out if it does not exist (no fallback).
#                  If unset, installs the latest stable (non-draft, non-prerelease) release.
#   GTE_LOCAL_ZIP  (testing aid) path to a local ZIP; skips download/SHA lookup. Used by tests.
#
# Uninstall:
#   Remove-Item -Recurse -Force ~\.codex\skills\thinking-engine
#   (or the thinking-engine subdirectory inside your custom SKILL_DIR / CODEX_HOME\skills)
#   NEVER delete the whole ~\.codex, ~\.codex\skills or SKILL_DIR directory.
#
# Safety properties: no admin rights, no system directories, temp dir always cleaned,
# SHA-256 verification against the release's SHA256SUMS (when available), path-traversal
# rejection, backup + rollback of an existing installation.

$ErrorActionPreference = "Stop"
$ProgressPreference = "SilentlyContinue"

$Repo = "Gerson369/global-thinking-engine"
$SkillName = "thinking-engine"

# ---------- resolve target directory (SKILL_DIR > CODEX_HOME > ~\.codex\skills) ----------

if ($env:SKILL_DIR) {
    $TargetBase = $env:SKILL_DIR.TrimEnd('\', '/')
    $PathSource = "SKILL_DIR"
} elseif ($env:CODEX_HOME) {
    $TargetBase = Join-Path $env:CODEX_HOME.TrimEnd('\', '/') "skills"
    $PathSource = "CODEX_HOME/skills"
} else {
    $TargetBase = Join-Path $env:USERPROFILE ".codex\skills"
    $PathSource = "default (~/.codex/skills)"
}
$TargetDir = Join-Path $TargetBase $SkillName

# ---------- temp workspace ----------

$Work = Join-Path ([System.IO.Path]::GetTempPath()) "gte-install-$PID"
if (Test-Path $Work) { Remove-Item $Work -Recurse -Force }
New-Item -ItemType Directory -Path $Work -Force | Out-Null

# ---------- network helpers ----------

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$Headers = @{ "User-Agent" = "gte-installer" }

try {
    # ---------- resolve release ----------

    $ZipPath = $null; $SumsPath = $null; $Tag = $null
    if ($env:GTE_LOCAL_SUMS) { $SumsPath = $env:GTE_LOCAL_SUMS }
    if ($env:GTE_LOCAL_ZIP) {
        if (-not (Test-Path $env:GTE_LOCAL_ZIP)) { throw "GTE_LOCAL_ZIP not found: $($env:GTE_LOCAL_ZIP)" }
        $ZipPath = $env:GTE_LOCAL_ZIP
        $Tag = if ($env:SKILL_VERSION) { $env:SKILL_VERSION } else { "v6.0.0" }
        Write-Host "==> Testing mode: using local ZIP $ZipPath (assumed tag $Tag)"
    } else {
        $ApiBase = "https://api.github.com/repos/$Repo/releases"
        if ($env:SKILL_VERSION) {
            Write-Host "==> Resolving release $($env:SKILL_VERSION) (strict, no fallback)"
            try {
                $Rel = Invoke-RestMethod -Uri "$ApiBase/tags/$($env:SKILL_VERSION)" -Headers $Headers
            } catch {
                throw "version $($env:SKILL_VERSION) not found (no fallback to other versions)"
            }
            if ($Rel.draft) { throw "version $($env:SKILL_VERSION) is a draft release" }
        } else {
            Write-Host "==> Resolving latest stable release (drafts and prereleases ignored)"
            try {
                $Rel = Invoke-RestMethod -Uri "$ApiBase/latest" -Headers $Headers
            } catch { throw "could not reach GitHub API (check network/proxy)" }
        }
        $Tag = $Rel.tag_name
        if (-not $Tag) { throw "could not parse release tag" }
        $Asset = $Rel.assets | Where-Object { $_.name -like "*$SkillName*.zip" } | Select-Object -First 1
        if (-not $Asset) { throw "no $SkillName ZIP asset found on release $Tag" }
        $SumsAsset = $Rel.assets | Where-Object { $_.name -eq "SHA256SUMS" } | Select-Object -First 1

        Write-Host "==> Downloading $($Asset.browser_download_url)"
        $ZipPath = Join-Path $Work $Asset.name
        Invoke-WebRequest -Uri $Asset.browser_download_url -OutFile $ZipPath -UseBasicParsing
        if ($SumsAsset) {
            Write-Host "==> Downloading SHA256SUMS for integrity verification"
            $SumsPath = Join-Path $Work "SHA256SUMS"
            Invoke-WebRequest -Uri $SumsAsset.browser_download_url -OutFile $SumsPath -UseBasicParsing
        }
    }
    $ZipName = [System.IO.Path]::GetFileName($ZipPath)

    # ---------- SHA-256 verification (before extraction) ----------

    $HashVerified = $false
    if ($SumsPath) {
        $SumsContent = Get-Content $SumsPath -ErrorAction SilentlyContinue
        $Expected = ($SumsContent | Where-Object { $_ -match [regex]::Escape($ZipName) } |
            ForEach-Object { ($_ -split '\s+')[0] } | Select-Object -First 1)
        if (-not $Expected) { throw "SHA256SUMS has no entry for $ZipName" }
        $Actual = (Get-FileHash -Path $ZipPath -Algorithm SHA256).Hash.ToLower()
        if ($Actual -ne $Expected.ToLower()) {
            throw "SHA-256 mismatch: expected $Expected, got $Actual - aborting; existing installation (if any) is untouched"
        }
        Write-Host "==> SHA-256 verified: $Actual"
        $HashVerified = $true
    } else {
        Write-Host "==> Warning: no SHA256SUMS asset on this release; performing STRUCTURAL CHECKS ONLY (no hash verification)"
    }

    # ---------- ZIP path safety (before extraction) ----------

    Add-Type -AssemblyName System.IO.Compression.FileSystem
    $Zip = [System.IO.Compression.ZipFile]::OpenRead($ZipPath)
    try {
        $Entries = $Zip.Entries | ForEach-Object { $_.FullName }
        $Bad = $Entries | Where-Object { $_ -match '(^|/)\.\.(/|$)' -or $_ -match '^/' -or $_ -match '^[A-Za-z]:' }
        if ($Bad) { throw "ZIP contains absolute or ../ traversal entries: $($Bad -join ', ')" }
        $Roots = $Entries | Where-Object { $_ } | ForEach-Object { ($_ -split '/')[0] } | Sort-Object -Unique
        $BadRoots = $Roots | Where-Object { $_ -ne $SkillName }
        if ($BadRoots) { throw "ZIP has entries outside the '$SkillName/' root: $($BadRoots -join ', ')" }
    } finally { $Zip.Dispose() }
    Write-Host "==> ZIP path safety: OK (single $SkillName/ root, no traversal, no absolute paths)"

    # ---------- extract ----------

    $Extract = Join-Path $Work "extract"
    Expand-Archive -Path $ZipPath -DestinationPath $Extract -Force
    $Staged = Join-Path $Extract $SkillName

    # ---------- structural verification ----------

    $SkillMd = Join-Path $Staged "SKILL.md"
    if (-not (Test-Path $SkillMd)) { throw "SKILL.md missing inside package" }
    $NameLine = (Select-String -Path $SkillMd -Pattern '^name:\s*(.+)$' | Select-Object -First 1).Matches.Groups[1].Value.Trim().Trim('"', "'")
    if ($NameLine -ne $SkillName) { throw "SKILL.md declares name '$NameLine', expected '$SkillName'" }
    $VersionFile = Join-Path $Staged "VERSION"
    if (-not (Test-Path $VersionFile)) { throw "VERSION file missing inside package" }
    $PkgVersion = (Get-Content $VersionFile -Raw).Trim()
    $ExpectedPkgVersion = $Tag.TrimStart('v')
    if ($PkgVersion -ne $ExpectedPkgVersion) { throw "package VERSION is '$PkgVersion' but release tag is '$Tag'" }
    Write-Host "==> Structure: OK (SKILL.md name=$SkillName, VERSION=$PkgVersion matches tag $Tag)"

    # ---------- install with backup / rollback ----------

    $HadPrevious = $false; $Replaced = $false; $Restored = $false; $BackupDir = $null
    if (Test-Path $TargetDir) {
        $HadPrevious = $true
        $OldVersion = if (Test-Path (Join-Path $TargetDir "VERSION")) { (Get-Content (Join-Path $TargetDir "VERSION") -Raw).Trim() } else { "unknown" }
        $BackupDir = "$TargetDir.bak.$PID"
        Write-Host "==> Existing installation found (v$OldVersion); backing up to $BackupDir"
        Move-Item -Path $TargetDir -Destination $BackupDir
        try {
            if (-not (Test-Path $TargetBase)) { New-Item -ItemType Directory -Path $TargetBase -Force | Out-Null }
            Copy-Item -Path $Staged -Destination $TargetDir -Recurse
            $NewOk = (Test-Path (Join-Path $TargetDir "SKILL.md")) -and
                      ((Get-Content (Join-Path $TargetDir "VERSION") -Raw).Trim() -eq $PkgVersion)
            if (-not $NewOk) { throw "post-install verification failed" }
            Remove-Item $BackupDir -Recurse -Force
            $Replaced = $true
            Write-Host "==> Replaced previous version; backup removed after verification"
        } catch {
            Write-Host "Error: install failed; restoring previous version" -ForegroundColor Red
            if (Test-Path $TargetDir) { Remove-Item $TargetDir -Recurse -Force }
            Move-Item -Path $BackupDir -Destination $TargetDir
            $Restored = $true
            throw "rollback complete; previous version kept"
        }
    } else {
        if (-not (Test-Path $TargetBase)) { New-Item -ItemType Directory -Path $TargetBase -Force | Out-Null }
        Copy-Item -Path $Staged -Destination $TargetDir -Recurse
        if (-not (Test-Path (Join-Path $TargetDir "SKILL.md"))) { throw "post-install verification failed (SKILL.md missing)" }
    }

    # ---------- summary ----------

    $FilesInstalled = (Get-ChildItem $TargetDir -Recurse -File).Count
    Write-Host ""
    Write-Host "============================================================"
    Write-Host "Install summary"
    Write-Host "  Installed version : $PkgVersion (tag $Tag)"
    Write-Host "  Install directory : $TargetDir"
    Write-Host "  Path source       : $PathSource"
    Write-Host "  Invocation name   : `$$SkillName"
    Write-Host "  Files installed   : $FilesInstalled"
    Write-Host "  Previous version  : $(if ($HadPrevious) { 'yes' } else { 'no' })"
    Write-Host "  Replaced          : $(if ($Replaced) { 'yes (backup verified then removed)' } else { 'no' })"
    Write-Host "  Rollback happened : $(if ($Restored) { 'yes' } else { 'no' })"
    Write-Host "  Temp dir cleaned  : yes"
    Write-Host "  Verification      : $(if ($HashVerified) { 'SHA-256 + structure' } else { 'structure only (no SHA256SUMS asset)' })"
    Write-Host "============================================================"
    Write-Host ""
    Write-Host "Uninstall anytime with:"
    Write-Host "  Remove-Item -Recurse -Force `"$TargetDir`""
    Write-Host "(never delete the whole skills directory)"
} finally {
    if (Test-Path $Work) { Remove-Item $Work -Recurse -Force -ErrorAction SilentlyContinue }
}
