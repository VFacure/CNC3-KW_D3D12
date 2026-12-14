# KWD3D12: Direct3D 12 for C&C 3: Kane's Wrath

**Run Kane's Wrath on the graphics path of modern Windows.**

Kane's Wrath draws with Direct3D 9. KWD3D12 makes it draw through **Direct3D 12** instead, using D3D9On12, the
translation layer Microsoft builds into Windows 10 and 11. One installer, one small DLL, nothing third-party. It is the
Kane's Wrath edition of [TWD3D12](https://github.com/VFacure/CNC3-TW_D3D12), built from the same source.

<!-- Screenshot: Kane's Wrath running under KWD3D12, with KWD3D12.log showing the Direct3D 12 renderer. -->

## What you get

- **A modern renderer for an old game.** The game's Direct3D 9 calls go through Windows' own Direct3D 12 layer.
- **Your game stays your game.** It changes no game file, no saves, no replays and nothing in the simulation. The
  floating-point settings the game relies on are the same as under plain Direct3D 9 (tested).
- **A switch, not a commitment.** Set `Enabled=0` in `KWD3D12.ini` for plain Direct3D 9 without uninstalling.
- **A careful installer.** It checks that the target is the game's executable, and won't overwrite another
  `d3d9.dll` such as ReShade or DXVK.
- **Plays well with others.** Works on its own or together with the KWEngine engine improvements, installed in either
  order.

Will it be faster? That depends on your PC and graphics driver. On some machines Direct3D 12 handles the game's many
small draw calls better; on others it is slower. `KWD3D12.log` tells you which renderer the game used, so try it and
see.

## Install

1. Close Kane's Wrath.
2. Download `KWD3D12Setup.exe` from [Releases](https://github.com/VFacure/CNC3-KW_D3D12/releases/latest).
3. Run it and press **I**. It finds the game through the registry; otherwise run
   `KWD3D12Setup.exe install --path "<Kane's Wrath folder>"`.
4. Start the game as usual.

**Uninstall:** close the game, run `KWD3D12Setup.exe` and press **U**. If you installed KWEngine after this package,
uninstall KWEngine first (the setup tells you).

## Compatibility

- **Kane's Wrath 1.2** (retail, The First Decade, Origin, Steam) and the **2025 update, 1.3** (Steam, EA app),
  including the 4 GB (Large Address Aware) patched game. The layer uses no engine address, so no exact game file is
  required: the installer only notes whether your build is one already tested.
- The setup installs into every build folder it finds: `RetailExe\1.2` (the one mods use) and the 2025 update's
  `RetailExe\1.3`. To install into one folder only, pass it: `--path "<game folder>\RetailExe\1.3"`.
- **Windows 10 or 11** with a Direct3D 12 graphics driver. If D3D9On12 isn't available, the game quietly uses plain
  Direct3D 9.
- Found a crash, a missing effect or wrong colours? Please open an issue.

## Credits

- Built on D3D9On12, part of Microsoft Windows.
- Command & Conquer 3 is a trademark of Electronic Arts. This mod is not affiliated with or endorsed by EA.

---

## For modders / building from source

KWD3D12 is Windows' built-in D3D9On12 layer behind a small `d3d9.dll`, with an installer that accepts any build of the game and a byte-exact
uninstall, shipped separately from the KWEngine engine improvements.

The source is **shared** with the Tiberium Wars package ([CNC3-TW_D3D12](https://github.com/VFacure/CNC3-TW_D3D12)):
its `src` and `tests` are compiled here with `-DTWD_GAME_KW` (`src\twd3d12.h` there holds the game profile: names,
executable, hash, version), from a checkout beside this one. The layer itself is renderer-level and game-independent;
only the installer's tested-build list, paths and names differ.

- `.\build.ps1 [-Release]`: `build\d3d9.dll`, the tests, `build\KWD3D12Setup.exe`; package in `dist-dev\KWD3D12-<version>\`
  (with `-Release` also `dist\`, immutable). `build\SOURCE.txt` names the shared-source commit.
- `.\test.ps1`: device on Direct3D 12 headlessly, x87 control word, chaining behind KWEngine, installer scenarios
  alone and with KWEngine in both install orders (needs a built KWEngine and its `sandbox\exe\cnc3ep1.dat`).

Player readme: `README-KWD3D12.txt`. Design and evidence for D3D9On12: `docs/D3D9ON12.md` in CNC3-TW_D3D12.
No game binaries or third-party binaries are in git.
