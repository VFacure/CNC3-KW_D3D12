# KWD3D12 1.0.0: what changed from 0.1.0

The package is independent of KWEngine. 0.1.0 was installed and played by the owner in Kane's Wrath 1.2 ('the engine modifications are all perfect'); 1.0.0 relabels it.

## The complete change
- `src/twd3d12.h` (shared source, branch `main` of `CNC3-TW_D3D12`, worktree `sandbox/shared`): `TWD_KW_VERSION` "0.1.0" to "1.0.0". No other code changed. The TW line (`TWD_TW_VERSION`, branch `release/tw-1.0`) is untouched.
- `README-KWD3D12.txt`: title version; the "not known yet / not yet tested in the game itself" wording removed.
- `build.ps1` of the shared source (tooling): `Clear-PeTimestamps` also zeroes the 16-byte PDB GUID, the same fix as on the TW line (1f7789f), so that builds are byte-identical.
- `build.ps1`, `test.ps1` of this project: use `sandbox\shared` when present (the KW profile lives on the shared repository's `main`, while its working folder has the TW release branch checked out).
- `kits/KWD3D12.ini` is unchanged: `[D3D12] Enabled=1` is its only switch.

## Proof
- **Binary diff.** The 0.1.0 source was built with the fixed `build.ps1` and compared with the 1.0.0 `d3d9.dll`: exactly 4 bytes differ, both occurrences of "0.1.0" becoming "1.0.0" (two bytes each). No code byte differs.
- **Reproducible.** `build.ps1 -Release` run twice: the second reports "unchanged (identical rebuild)".
- **Tests.** See "Test run" below.

## Hashes (`dist\KWD3D12-1.0.0\SHA256SUMS.txt`)
```
f89fc894d53473cfb8082f587f3c3a1a3475376411f0e567d423438bc5e62d81  KWD3D12Setup.exe
b8a8824057b68811a0b2ae6d90e0a418373552a1534ed2e0f46ded557fd86c9f  README-KWD3D12.txt
```
The built `d3d9.dll` hash is `d3c98c2ffc7fb644672b6925254f61db118425bbab67bb719c33f20f03950181`.

## Rollback
`dist\KWD3D12-0.1.0` is kept as the one rollback until the owner has played 1.0.0.

## Test run (2026-11-15, game closed)
`test.ps1` on the final 1.0.0 build: ALL PASSED (60 PASS, 0 FAIL: headless D3D12 device, FPU control word, KWEngine chaining, installer scenarios alone and with KWEngine in both orders). Earlier runs failed only while the game was running (device-lost, and the installers refuse to start by design); they passed unchanged once it was closed.

## Installed
`KWD3D12.dll` `d3c98c2f...0181` (equals the build) in the owner's `RetailExe\1.2`, loaded through KWEngine (`Chain=KWD3D12.dll`), after KWEngine 1.0.0. Rollback: `KWD3D12Setup.exe uninstall`, then `dist\KWD3D12-0.1.0` install if wanted.
