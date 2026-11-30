<# Runs the headless KWD3D12 tests (build first with build.ps1): the shared tests of ..\CNC3-TW_D3D12 built for
   Kane's Wrath 1.2 (device on Direct3D 12, FPU control word, chaining behind KWEngine, installer scenarios
   alone and with KWEngineSetup in both orders). Needs ..\CNC3-KW_Engine_Improvements built for the
   combined scenarios and its sandbox\exe\cnc3ep1.dat. Exit code 0 = all passed. #>
$ErrorActionPreference = 'Stop'
$shared = if (Test-Path (Join-Path $PSScriptRoot 'sandbox\shared\test.ps1')) { Join-Path $PSScriptRoot 'sandbox\shared' } else { Join-Path $PSScriptRoot '..\CNC3-TW_D3D12' }
& (Join-Path $shared 'test.ps1') -Game KW -ProjectRoot $PSScriptRoot
exit $LASTEXITCODE
