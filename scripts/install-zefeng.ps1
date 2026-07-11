#requires -Version 5.1
[CmdletBinding()]
param([Parameter(Mandatory = $true)][string]$ProjectRoot)

& (Join-Path $PSScriptRoot 'install.ps1') -Profile 'zefeng' -ProjectRoot $ProjectRoot
