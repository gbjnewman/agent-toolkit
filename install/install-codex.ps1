[CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium')]
param(
    [switch]$Force
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$repositoryRoot = Split-Path -Parent $PSScriptRoot
$source = Join-Path $repositoryRoot 'global/AGENTS.md'

if ([string]::IsNullOrWhiteSpace($env:CODEX_HOME)) {
    $codexHome = Join-Path $HOME '.codex'
}
else {
    $codexHome = $env:CODEX_HOME
}

$destination = Join-Path $codexHome 'AGENTS.md'

if (-not (Test-Path -LiteralPath $source)) {
    throw "Global instructions were not found: $source"
}

if (Test-Path -LiteralPath $destination) {
    if (-not $Force) {
        Write-Warning "Skipping existing instructions: $destination. Use -Force to back them up and replace them."
        return
    }

    $backupPath = "$destination.backup-$(Get-Date -Format 'yyyyMMdd-HHmmssfff')"

    if (-not $PSCmdlet.ShouldProcess($destination, "Move existing file to $backupPath")) {
        return
    }

    Move-Item -LiteralPath $destination -Destination $backupPath
}

if (-not (Test-Path -LiteralPath $codexHome)) {
    if (-not $PSCmdlet.ShouldProcess($codexHome, 'Create Codex home directory')) {
        return
    }

    New-Item -ItemType Directory -Path $codexHome -Force | Out-Null
}

if ($PSCmdlet.ShouldProcess($destination, 'Install personal Codex instructions')) {
    Copy-Item -LiteralPath $source -Destination $destination -Force
    Write-Host "Installed: $destination"
}
