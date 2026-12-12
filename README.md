# Kill Log

A Counter-Strike-style kill feed for tactical missions in OpenXcom and OpenXcom3D. Each kill appears in the upper-right corner with the attacker's name, the weapon they used, and the victim's name. Friendly names appear in blue, hostile names in red, and neutral names in gray.

![A Sectoid Soldier kills Filipe Teixeira with a laser rifle. The rifle appears between the red and blue names in the upper-right corner.](screenshots/openxcom-battle.png)

## Reading the feed

**Kills** use the weapon's inventory sprite in its original colors, rotated 90 degrees clockwise. **Knockouts** use a gold sleep icon between the two names. In OpenXcom3D's first-person view, the compass stays visible beside the feed.

![Two weapon kills and a knockout in XPiratez HD. The third row shows a gold sleep icon, and the compass is visible to the right.](screenshots/openxcom3d-first-person.png)

**Environmental deaths** show just the cause icon and the victim's name. A blood drop means the unit bled out. A flame means the unit died from fire.

![Two environmental deaths in XPiratez HD. A red drop marks blood loss in the first row and an orange flame marks fire in the second.](screenshots/fire-and-bleeding.png)

## Compatibility and installation

Kill Log 1.3 requires an engine build with Kill Log support. The feed has been tested in patched classic OpenXcom and in an OpenXcom3D build running XPiratez HD. Classic OpenXcom uses the tactical map. OpenXcom3D also shows the feed in first-person view.

Once you have a compatible engine build and the mod files:

1. Copy the `KillLog` folder into your active user profile's `mods` directory. The resulting path should be `mods/KillLog/metadata.yml`.
2. From the main menu, open **Mods**, enable **Kill Log**, and apply the changes.
3. Start or load a tactical mission. The next kill, knockout, or environmental death will appear in the feed.

## Settings

The feed holds up to five events. Each row stays on screen for eight seconds by default. To change the duration, open `KillLog.rul` and set `custom` under `feed` to a value from 1 to 120 seconds.

The same element controls name colors. Set `color` for friendly units, `color2` for hostile units, and `border` for neutral units. These fields use packed RGB values written as decimal integers. Restart the game to apply changes.
