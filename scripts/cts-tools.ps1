[CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium')]
param(
    [ValidateSet('Inventory', 'Syntax', 'ReleaseCheck', 'Build')]
    [string]$Task = 'Inventory',
    [ValidateSet('main', 'elementor', 'posts-sync', 'presentations', 'demo')]
    [string]$Plugin = 'main',
    [string]$DemoRoot = '',
    [string]$Version = '',
    [string]$ZipDir = '',
    [switch]$AllowLocalWrites
)

$ErrorActionPreference = 'Stop'
$SuiteRoot = Split-Path -Parent $PSScriptRoot
$WorkspaceRoot = Split-Path -Parent $SuiteRoot
$PluginRoots = [ordered]@{
    'main' = $SuiteRoot
    'elementor' = Join-Path $WorkspaceRoot 'churchtools-suite-elementor'
    'posts-sync' = Join-Path $WorkspaceRoot 'churchtools-suite-posts-sync'
    'presentations' = Join-Path $WorkspaceRoot 'churchtools-suite-presentations'
    'demo' = $DemoRoot
}
$Slugs = @{
    'main' = 'churchtools-suite'
    'elementor' = 'churchtools-suite-elementor'
    'posts-sync' = 'churchtools-suite-posts-sync'
    'presentations' = 'churchtools-suite-presentations'
    'demo' = 'churchtools-suite-demo'
}
$LegacyTools = @{
    'create-wp-zip.ps1' = 'Local writes: ZIP, archive moves, temp cleanup'
    'build-wp-zips.ps1' = 'Local writes; -Release also publishes'
    'check-release.ps1' = 'Read-only release checks; four plugins, no demo'
    'deploy-scp.ps1' = 'LIVE DESTRUCTIVE: removes remote files before upload'
    'release-and-deploy-github.ps1' = 'Git add/commit/push and GitHub release'
    'auto-create-releases.ps1' = 'Local ZIP writes and GitHub release'
    'init-git-repo.ps1' = 'Git init/clone/remote changes and possible commit'
    'wp-env-setup.ps1' = 'Installs dependencies, restarts wp-env, rewrites log'
    'cts-tools.ps1' = 'Central entry: inventory/syntax/check/build; no publish/deploy'
}

function Invoke-CheckedCommand {
    param([string]$Command, [string[]]$Arguments)
    & $Command @Arguments
    if ($LASTEXITCODE -ne 0) {
        throw "$Command failed (exit $LASTEXITCODE)."
    }
}

function Get-SourceFiles {
    param([string]$Root)
    foreach ($item in Get-ChildItem -LiteralPath $Root -Force) {
        if ($item.Attributes -band [IO.FileAttributes]::ReparsePoint) { continue }
        if ($item.PSIsContainer) {
            if ($item.Name -in @('.git', 'node_modules', 'vendor', 'dist', 'release-dist', '.devin')) { continue }
            Get-SourceFiles -Root $item.FullName
        } else {
            $item
        }
    }
}

if ($Task -eq 'Inventory') {
    foreach ($name in $PluginRoots.Keys) {
        $root = $PluginRoots[$name]
        if (-not $root) {
            Write-Output "$name : not configured; supply -DemoRoot for the demo checkout"
            continue
        }
        if (-not (Test-Path -LiteralPath $root -PathType Container)) {
            Write-Output "$name : missing ($root)"
            continue
        }
        Write-Output "$name : $root"
        $scriptDir = Join-Path $root 'scripts'
        if (Test-Path -LiteralPath $scriptDir -PathType Container) {
            foreach ($file in Get-ChildItem -LiteralPath $scriptDir -File) {
                $description = $LegacyTools[$file.Name]
                if (-not $description) { $description = 'Unclassified: inspect before execution' }
                Write-Output "  $($file.Name) : $description"
            }
        }
    }
    return
}

if ($Task -eq 'ReleaseCheck') {
    if ($Plugin -ne 'main' -or $DemoRoot -or $Version) {
        throw 'ReleaseCheck uses the existing suite checker (four plugins, no demo); omit Plugin/DemoRoot/Version.'
    }
    $arguments = @('-NoProfile', '-File', (Join-Path $PSScriptRoot 'check-release.ps1'))
    if ($ZipDir) {
        $resolvedZipDir = (Resolve-Path -LiteralPath $ZipDir).Path
        if (-not (Test-Path -LiteralPath $resolvedZipDir -PathType Container)) { throw 'ZipDir must be a directory.' }
        $arguments += @('-ZipDir', $resolvedZipDir)
    }
    $shell = (Get-Process -Id $PID).Path
    Invoke-CheckedCommand -Command $shell -Arguments $arguments
    return
}

$root = $PluginRoots[$Plugin]
if (-not $root) { throw 'Supply -DemoRoot with the explicit demo plugin checkout path.' }
$root = (Resolve-Path -LiteralPath $root).Path
$mainFile = Join-Path $root ($Slugs[$Plugin] + '.php')
if (-not (Test-Path -LiteralPath $mainFile -PathType Leaf)) { throw "Plugin main file missing: $mainFile" }
if ($ZipDir) { throw 'ZipDir applies only to ReleaseCheck.' }
if ($Task -eq 'Syntax') {
    if ($Version -or $AllowLocalWrites) { throw 'Syntax does not accept Version or AllowLocalWrites.' }
    $files = @(Get-SourceFiles -Root $root)
    $phpFiles = @($files | Where-Object { $_.Extension -eq '.php' })
    $jsFiles = @($files | Where-Object { $_.Extension -eq '.js' })
    $psFiles = @($files | Where-Object { $_.Extension -eq '.ps1' })
    foreach ($extension in @('php', 'js')) {
        $count = if ($extension -eq 'php') { $phpFiles.Count } else { $jsFiles.Count }
        if ($count -gt 0) {
            $command = if ($extension -eq 'php') { 'php' } else { 'node' }
            Get-Command $command -CommandType Application -ErrorAction Stop | Out-Null
        }
    }
    foreach ($file in $psFiles) {
        $tokens = $null
        $parseErrors = $null
        [Management.Automation.Language.Parser]::ParseFile($file.FullName, [ref]$tokens, [ref]$parseErrors) | Out-Null
        if ($parseErrors.Count -gt 0) {
            throw "PowerShell parse failed: $($file.FullName): $($parseErrors.Message -join '; ')"
        }
    }
    foreach ($file in $phpFiles) {
        Invoke-CheckedCommand -Command 'php' -Arguments @('-l', $file.FullName)
    }
    foreach ($file in $jsFiles) {
        Invoke-CheckedCommand -Command 'node' -Arguments @('--check', $file.FullName)
    }
    Write-Output "Syntax OK: $($phpFiles.Count) PHP, $($jsFiles.Count) JavaScript, $($psFiles.Count) PowerShell. Inline JS and browser behavior are not tested."
    return
}

if ($Version -notmatch '^\d+(\.\d+){1,3}$') { throw 'Build requires an explicit numeric Version (two to four components).' }
$content = Get-Content -LiteralPath $mainFile -Raw -Encoding UTF8
$header = [regex]::Match($content, '(?m)^\s*\*?\s*Version:\s*([^\s]+)')
if (-not $header.Success -or $header.Groups[1].Value -ne $Version) {
    throw 'Requested Version does not match the plugin header.'
}
$buildScript = Join-Path $PSScriptRoot 'create-wp-zip.ps1'
$arguments = @('-NoProfile', '-File', $buildScript, '-Plugin', $Plugin, '-Version', $Version)
if ($Plugin -eq 'demo') {
    $buildScript = Join-Path $root 'scripts\create-wp-zip.ps1'
    $arguments = @('-NoProfile', '-File', $buildScript, '-Version', $Version)
}
if (-not (Test-Path -LiteralPath $buildScript -PathType Leaf)) { throw "Build script missing: $buildScript" }
$action = 'Build ZIP in C:\privat; existing ZIPs may be archived and existing temp build directories deleted. No publish or deploy.'
if (-not $AllowLocalWrites -and -not $WhatIfPreference) {
    throw 'Build writes/archives files and deletes temp build directories. Inspect the builder and explicitly supply -AllowLocalWrites after approval, or use -WhatIf.'
}
if ($PSCmdlet.ShouldProcess("$Plugin $Version using $buildScript", $action)) {
    $shell = (Get-Process -Id $PID).Path
    Invoke-CheckedCommand -Command $shell -Arguments $arguments
}
