KWD3D12 1.0.1 - Direct3D 12 renderer path for Command & Conquer 3: Kane's Wrath
=================================================================================

WHAT IT DOES
The game draws with Direct3D 9. This package makes it draw through Direct3D 12 instead, using
"D3D9On12", the translation layer that Microsoft ships inside Windows 10 and 11. Nothing
third-party is included: it is a small d3d9.dll that asks Windows for the Direct3D 12 path.
It is the Kane's Wrath edition of TWD3D12 (the Tiberium Wars package), built from the same source.

It does not change the game executable, the game data, saves, replays or the simulation. The
floating-point settings the game relies on are the same as with plain Direct3D 9 (tested).
Whether it is faster on your PC depends on the machine and the graphics driver. On some
machines Direct3D 12 is faster at many small draw calls; on others it is slower.

REQUIREMENTS
- Kane's Wrath 1.2 (RetailExe\1.2\cnc3ep1.dat) from any store, or the 2025 update (1.3), with or
  without the 4 GB / Large Address Aware patch. The layer uses no engine address, so any build of the
  game works; the installer only says whether your exact build is one already tested.
- Windows 10 or 11 with a Direct3D 12 graphics driver.

INSTALL
Close the game. Run KWD3D12Setup.exe and press I (or: KWD3D12Setup.exe install).
It finds the game through the registry (or pass --path "<Kane's Wrath folder>") and installs into
every build folder there: RetailExe\1.2 (the one mods use) and the 2025 update's RetailExe\1.3. To
install into one folder only, pass that folder: --path "<Kane's Wrath folder>\RetailExe\1.3".
In each folder:
- If no d3d9.dll is there, it installs as d3d9.dll.
- If KWEngine (the engine-improvements package) is installed, it installs as KWD3D12.dll
  and KWEngine loads it. You can install the two packages in either order.
- If another d3d9.dll (ReShade, DXVK, ...) is there, it refuses and changes nothing.

SWITCH IT OFF WITHOUT UNINSTALLING
Edit KWD3D12.ini beside cnc3ep1.dat: Enabled=0 gives plain Direct3D 9.
KWD3D12.log says which renderer the game used.

UNINSTALL
Close the game. KWD3D12Setup.exe uninstall. It removes its files and restores KWEngine.ini.
If you installed KWEngine after this package, uninstall KWEngine first (the setup tells you).

KNOWN LIMITS
- Report crashes, missing effects, wrong colours, or
  problems with the minimap rotator or the zoom mod.
- If D3D9On12 is not available, the game silently uses plain Direct3D 9 (see the log).
