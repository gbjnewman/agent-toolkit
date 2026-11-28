[CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium')]
param(
    [switch]$Force
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$repositoryRoot = Split-Path -Parent $PSScriptRoot

if ([string]::IsNullOrWhiteSpace($env:CODEX_HOME)) {
    $codexHome = Join-Path $HOME '.codex'
}
else {
    $codexHome = $env:CODEX_HOME
}

$agentHome = Join-Path $HOME '.agents'

function Install-ManagedPath {
    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Source,

        [Parameter(Mandatory = $true)]
        [string]$Destination,

        [switch]$Replace
    )

    if (-not (Test-Path -LiteralPath $Source)) {
        throw "Source does not exist: $Source"
    }

    if (Test-Path -LiteralPath $Destination) {
        if (-not $Replace) {
            Write-Warning "Skipping existing destination: $Destination. Use -Force to back it up and replace it."
            return
        }

        $backupPath = "$Destination.backup-$(Get-Date -Format 'yyyyMMdd-HHmmssfff')"

        if (-not $PSCmdlet.ShouldProcess($Destination, "Move existing path to $backupPath")) {
            return
        }

        Move-Item -LiteralPath $Destination -Destination $backupPath
    }

    $parentDirectory = Split-Path -Parent $Destination

    if (-not (Test-Path -LiteralPath $parentDirectory)) {
        if (-not $PSCmdlet.ShouldProcess($parentDirectory, 'Create directory')) {
            return
        }

        New-Item -ItemType Directory -Path $parentDirectory -Force | Out-Null
    }

    if (-not $PSCmdlet.ShouldProcess($Destination, "Install from $Source")) {
        return
    }

    if (Test-Path -LiteralPath $Source -PathType Container) {
        New-Item -ItemType Directory -Path $Destination -Force | Out-Null

        Get-ChildItem -LiteralPath $Source -Force | ForEach-Object {
            Copy-Item -LiteralPath $_.FullName -Destination $Destination -Recurse -Force
        }
    }
    else {
        Copy-Item -LiteralPath $Source -Destination $Destination -Force
    }

    Write-Host "Installed: $Destination"
}

$globalInstructions = Join-Path $repositoryRoot 'global/AGENTS.md'
$standardsSource = Join-Path $repositoryRoot 'standards'
$skillsSource = Join-Path $repositoryRoot '.agents/skills'

if (-not (Test-Path -LiteralPath $globalInstructions)) {
    throw "Global instructions were not found: $globalInstructions"
}

if (-not (Test-Path -LiteralPath $standardsSource -PathType Container)) {
    throw "Standards directory was not found: $standardsSource"
}

if (-not (Test-Path -LiteralPath $skillsSource -PathType Container)) {
    throw "Skills directory was not found: $skillsSource"
}

$installWhatIf = $WhatIfPreference

Install-ManagedPath -Source $globalInstructions -Destination (Join-Path $codexHome 'AGENTS.md') -Replace:$Force -WhatIf:$installWhatIf
Install-ManagedPath -Source $standardsSource -Destination (Join-Path $agentHome 'standards') -Replace:$Force -WhatIf:$installWhatIf

$skillDirectories = Get-ChildItem -LiteralPath $skillsSource -Directory

foreach ($skillDirectory in $skillDirectories) {
    $destination = Join-Path (Join-Path $agentHome 'skills') $skillDirectory.Name
    Install-ManagedPath -Source $skillDirectory.FullName -Destination $destination -Replace:$Force -WhatIf:$installWhatIf
}

Write-Host 'Codex personal instructions and skills installation finished.'
