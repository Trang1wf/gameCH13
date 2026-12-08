# Menu Fix 07 — title legibility and bilingual UI

## Reported issues addressed
- The title artwork was highly distressed and allowed the 3D corridor/fixtures to show through parts of the letters.
- A ceiling fixture was projected behind the title area.
- Settings did not offer an English language option.

## Changes
- Added `assets/branding/canho13_title_clean.png`, rendered from the bundled Be Vietnam Pro font with solid glyph alpha, warm stone-colored `CĂN HỘ`, red `13`, and a separate subtitle line `ĐÊM TRỞ VỀ`.
- The menu scene now uses the clean title artwork instead of the previous cut-out distressed title.
- Shifted the physical fluorescent fixtures to the corridor sides and adjusted the flicker-light positions away from the central title.
- Moved the menu panel down to Y=432 in the 1600x900 reference viewport.
- Added a Vietnamese / English OptionButton at the top of Settings. The selection persists through `user://canho13_settings.cfg`.
- Localized main-menu buttons, Settings labels, start-status message, close action, and fiction footer. The game title itself remains unchanged as the proper title.

## Scope note
This revision translates the frontend/menu UI only. English story dialogue, subtitles, documents, and in-game objectives will be localized as those chapters are implemented.

## Validation
- Confirmed every `res://` asset path referenced by the current menu script exists in the project.
- Confirmed the new title PNG exists and has an alpha channel.
- ZIP CRC integrity checked after packaging.
- Godot executable is not present in the build environment; runtime import/F5 validation remains to be done on Windows.


## MENU FIX 08 – HIT MASTER title layout
- Replaced the oversized title PNG with centered Godot Label controls for CĂN HỘ and 13.
- Added a separate centered subtitle label.
- Changed the brand line from HIT PRESENTS to HIT MASTER.
- Moved the menu panel slightly lower to keep a clear gap below the subtitle.
