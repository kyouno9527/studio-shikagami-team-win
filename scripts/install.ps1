#requires -Version 5.1
[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [ValidateSet('lipeng', 'mark', 'zefeng')]
    [string]$Profile,

    [Parameter(Mandatory = $true)]
    [string]$ProjectRoot
)

$ErrorActionPreference = 'Stop'
$PackageRoot = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$ProjectRoot = [System.IO.Path]::GetFullPath($ProjectRoot)

if (-not (Test-Path -LiteralPath $ProjectRoot -PathType Container)) {
    throw "ProjectRoot does not exist: $ProjectRoot"
}

$SkillSource = Join-Path $PackageRoot 'skills\studio-shikagami'
$SkillTarget = Join-Path $ProjectRoot 'skills\studio-shikagami'
$GenericBlockPath = Join-Path $PackageRoot 'AGENTS_STUDIO_SNIPPET.md'
$ProfileBlockPath = Join-Path $PackageRoot ("profiles\{0}\AGENTS_PROFILE.md" -f $Profile)
$AgentsPath = Join-Path $ProjectRoot 'AGENTS.md'

if (-not (Test-Path -LiteralPath $SkillSource -PathType Container)) {
    throw "Skill source is missing: $SkillSource"
}
if (-not (Test-Path -LiteralPath $ProfileBlockPath -PathType Leaf)) {
    throw "Profile is missing: $ProfileBlockPath"
}

New-Item -ItemType Directory -Force -Path $SkillTarget | Out-Null
Copy-Item -Path (Join-Path $SkillSource '*') -Destination $SkillTarget -Recurse -Force

function Add-MarkedBlockOnce {
    param(
        [Parameter(Mandatory = $true)][string]$TargetPath,
        [Parameter(Mandatory = $true)][string]$Marker,
        [Parameter(Mandatory = $true)][string]$BlockPath
    )

    $Block = Get-Content -Raw -Encoding UTF8 -LiteralPath $BlockPath
    if (-not (Test-Path -LiteralPath $TargetPath -PathType Leaf)) {
        Set-Content -Encoding UTF8 -LiteralPath $TargetPath -Value $Block
        return
    }

    $Existing = Get-Content -Raw -Encoding UTF8 -LiteralPath $TargetPath
    if ($Existing.IndexOf($Marker, [System.StringComparison]::Ordinal) -lt 0) {
        Add-Content -Encoding UTF8 -LiteralPath $TargetPath -Value ("`r`n`r`n" + $Block)
    }
}

Add-MarkedBlockOnce -TargetPath $AgentsPath -Marker 'STUDIO_SHIKAGAMI_BEGIN' -BlockPath $GenericBlockPath
Add-MarkedBlockOnce -TargetPath $AgentsPath -Marker ("STUDIO_PROFILE_BEGIN:{0}" -f $Profile) -BlockPath $ProfileBlockPath

Write-Host "[studio-shikagami] profile=$Profile"
Write-Host "[studio-shikagami] installed into: $ProjectRoot"
Write-Host "[studio-shikagami] verify: $SkillTarget\SKILL.md"
