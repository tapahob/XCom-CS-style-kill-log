# Kill Log

A Counter-Strike-style kill feed for tactical missions in OpenXcom and OpenXcom3D. Each kill appears in the upper-right corner with the attacker's name, the weapon they used, and the victim's name. Friendly names appear in blue, hostile names in red, and neutral names in gray.

## Windows drag-and-drop install

1. Download the ZIP for your existing game installation.
   - [Classic OpenXcom for Windows x64](downloads/KillLog-1.4-classic-win64.zip?raw=1) for the SDL 1.2 build. Open the game folder containing `OpenXcom.exe`, `SDL.dll`, and `standard`.
   - [Standalone OpenXcom3D by b0realis for Windows x64](downloads/KillLog-1.4-openxcom3d-win64.zip?raw=1) for **1.18 experimental 3**. Open the game folder containing `play.bat`, `bin`, and `data`. This edition uses the standard OpenXcom3D profile and game data.
   - [OpenXcom3D with XPiratez HD for Windows x64](downloads/KillLog-1.4-hd3d-win64.zip?raw=1) for the combined 1.18 experimental 3 installation. Open the game folder containing `play-HD-3D.bat` and `XPiratez-HD-3D`.
2. **Drag everything inside the ZIP into that game folder.** Merge folders when prompted.
3. For standalone OpenXcom3D, double-click **Play Kill Log 3D.bat**. For either of the other editions, double-click **Play Kill Log.bat**. Start or load a tactical mission to see the feed.

Each ZIP includes a separate executable with Kill Log support built in. Your original executable and launcher stay in place. The new launcher uses your existing game data and profile. It enables Kill Log on first discovery. If you previously disabled the mod, you can turn it back on under **Mods**.

![A Sectoid Soldier kills Filipe Teixeira with a laser rifle. The rifle appears between the red and blue names in the upper-right corner.](screenshots/openxcom-battle.png)

## Reading the feed

**Kills** use the weapon's inventory sprite in its original colors, rotated 90 degrees clockwise. **Knockouts** use a gold sleep icon between the two names. In OpenXcom3D's first-person view, the compass stays visible beside the feed.

![Two weapon kills and a knockout in XPiratez HD. The third row shows a gold sleep icon, and the compass is visible to the right.](screenshots/openxcom3d-first-person.png)

![Standalone OpenXcom3D in first-person view with a color laser rifle, a knockout icon, and the compass on the right.](screenshots/standalone-openxcom3d.png)

**Environmental deaths** show just the cause icon and the victim's name. A blood drop means the unit bled out. A flame means the unit died from fire.

![Two environmental deaths in XPiratez HD. A red drop marks blood loss in the first row and an orange flame marks fire in the second.](screenshots/fire-and-bleeding.png)

## Other installations and source builds

If your engine already includes Kill Log support, copy the [KillLog folder](KillLog) to `mods/KillLog` in your active profile and enable it under **Mods**. Stock OpenXcom requires engine support to record casualties and draw the feed. Windows players using the ZIPs above can skip the build steps.

To build from source, apply the patches from the root of the matching checkout with `git apply <path-to-patch>`, then follow that engine's build instructions.

- **Classic OpenXcom.** Start at [OpenXcom commit 4a4bae5](https://github.com/OpenXcom/OpenXcom/tree/4a4bae5fa2e5a09282928e84943fc84b093e34ff) and apply [openxcom.patch](patches/openxcom.patch).
- **Standalone OpenXcom3D (1.18 experimental 3).** Start at [OXCE commit f0134ef](https://github.com/MeridianOXC/OpenXcom/tree/f0134ef8065799c7723953d64b565f7832bfd782). Apply [the original OpenXcom3D patch](https://github.com/b0realis/OpenXcom3D/blob/9d671993c3601f2b6c7a8bf37cb66789d7504ab6/openxcom3d.patch), then apply [the standalone Kill Log patch](patches/openxcom3d-standalone.patch). The Windows package uses the original game's SDL runtime and the [64-bit support libraries from this OXCE revision](https://github.com/MeridianOXC/OpenXcom/tree/f0134ef8065799c7723953d64b565f7832bfd782/deps/lib/x64).
- **OpenXcom3D with XPiratez HD.** Start at [XPiratez HD engine commit ab99d4b](https://github.com/vlourie/OpenXcom/tree/ab99d4b190055f60b7d7b29c5691e8178901538b). Unzip the [combined engine baseline](patches/hd3d-baseline.zip?raw=1), apply `hd3d-baseline.patch`, then apply the [Kill Log patch](patches/openxcom3d-xpiratez-hd.patch). If you already have the combined source tree at `950569237fa2e3c8636165e7a68f803a6dc0d7ad`, apply just the Kill Log patch.

The engine patches include code from OpenXcom. See the [upstream engine license](patches/COPYING).

## Settings

The feed holds up to five events. Each row stays on screen for eight seconds by default. To change the duration, open `KillLog.rul` and set `custom` under `feed` to a value from 1 to 120 seconds.

The same element controls name colors. Set `color` for friendly units, `color2` for hostile units, and `border` for neutral units. These fields use packed RGB values written as decimal integers. Restart the game to apply changes.
