<#
.SYNOPSIS
    Builds KWD3D12 (build\d3d9.dll), its tests and the installer build\KWD3D12Setup.exe for Kane's Wrath 1.2.
    The source is shared with Tiberium Wars: ..\CNC3-TW_D3D12 (src\, tests\), built here with -DTWD_GAME_KW.
    Outputs and the player package go to this project.
.PARAMETER Release
    Also publish dist\KWD3D12-<version> (immutable once it exists; version TWD_KW_VERSION in src\twd3d12.h).
#>
param([string]$ZigPath, [switch]$Release)
$ErrorActionPreference = 'Stop'
# Shared source: sandbox\shared (a git worktree of the shared repository's main branch, which carries the KW
# profile) when present, else ..\CNC3-TW_D3D12.
$shared = if (Test-Path (Join-Path $PSScriptRoot 'sandbox\shared\build.ps1')) { Join-Path $PSScriptRoot 'sandbox\shared' } else { Join-Path $PSScriptRoot '..\CNC3-TW_D3D12' }
if (-not (Test-Path (Join-Path $shared 'build.ps1'))) { throw "Shared source not found: $shared" }
& (Join-Path $shared 'build.ps1') -Game KW -ProjectRoot $PSScriptRoot -ZigPath $ZigPath -Release:$Release
if (-not $?) { throw 'KWD3D12 build failed.' }
$commit = (& git -C $shared rev-parse HEAD 2>$null); $dirty = (& git -C $shared status --porcelain -- src tests 2>$null)
"shared source: CNC3-TW_D3D12 $commit$(if ($dirty) { ' (with uncommitted changes)' })" | Set-Content -Encoding ascii (Join-Path $PSScriptRoot 'build\SOURCE.txt')
Get-Content (Join-Path $PSScriptRoot 'build\SOURCE.txt')
