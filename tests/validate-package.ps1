#requires -Version 5.1
[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'
$PackageRoot = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$SkillRoot = Join-Path $PackageRoot 'skills\studio-shikagami'

$RequiredFiles = @(
    (Join-Path $SkillRoot 'SKILL.md'),
    (Join-Path $SkillRoot 'agents\openai.yaml'),
    (Join-Path $SkillRoot 'references\studio-examples.md'),
    (Join-Path $SkillRoot 'references\cocos-windows.md'),
    (Join-Path $SkillRoot 'references\backend-packet-data.md'),
    (Join-Path $SkillRoot 'references\cocos-client-algorithm.md'),
    (Join-Path $SkillRoot 'references\lead-programmer.md'),
    (Join-Path $PackageRoot 'profiles\lipeng\AGENTS_PROFILE.md'),
    (Join-Path $PackageRoot 'profiles\mark\AGENTS_PROFILE.md'),
    (Join-Path $PackageRoot 'profiles\zefeng\AGENTS_PROFILE.md')
)

foreach ($File in $RequiredFiles) {
    if (-not (Test-Path -LiteralPath $File -PathType Leaf)) {
        throw "Required file is missing: $File"
    }
}

$PowerShellFiles = Get-ChildItem -LiteralPath (Join-Path $PackageRoot 'scripts') -Filter '*.ps1' -File
$PowerShellFiles += Get-Item -LiteralPath $MyInvocation.MyCommand.Path

foreach ($File in $PowerShellFiles) {
    $Tokens = $null
    $Errors = $null
    [System.Management.Automation.Language.Parser]::ParseFile($File.FullName, [ref]$Tokens, [ref]$Errors) | Out-Null
    if ($Errors.Count -gt 0) {
        $Messages = ($Errors | ForEach-Object { $_.Message }) -join '; '
        throw "PowerShell parse failed for $($File.FullName): $Messages"
    }
}

$TempRoot = Join-Path ([System.IO.Path]::GetTempPath()) ("studio-shikagami-test-" + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Force -Path $TempRoot | Out-Null

try {
    foreach ($Profile in @('lipeng', 'mark', 'zefeng')) {
        $ProjectRoot = Join-Path $TempRoot $Profile
        New-Item -ItemType Directory -Force -Path $ProjectRoot | Out-Null

        & (Join-Path $PackageRoot 'scripts\install.ps1') -Profile $Profile -ProjectRoot $ProjectRoot | Out-Null
        & (Join-Path $PackageRoot 'scripts\install.ps1') -Profile $Profile -ProjectRoot $ProjectRoot | Out-Null

        $AgentsPath = Join-Path $ProjectRoot 'AGENTS.md'
        $SkillPath = Join-Path $ProjectRoot 'skills\studio-shikagami\SKILL.md'
        if (-not (Test-Path -LiteralPath $SkillPath -PathType Leaf)) {
            throw "Skill install failed for profile: $Profile"
        }

        $Agents = Get-Content -Raw -Encoding UTF8 -LiteralPath $AgentsPath
        if (([regex]::Matches($Agents, 'STUDIO_SHIKAGAMI_BEGIN')).Count -ne 1) {
            throw "Generic AGENTS block is not idempotent for profile: $Profile"
        }
        if (([regex]::Matches($Agents, "STUDIO_PROFILE_BEGIN:$Profile")).Count -ne 1) {
            throw "Profile AGENTS block is not idempotent for profile: $Profile"
        }
    }
}
finally {
    if (Test-Path -LiteralPath $TempRoot) {
        Remove-Item -LiteralPath $TempRoot -Recurse -Force
    }
}

Write-Host 'validate-package.ps1: PASS'
