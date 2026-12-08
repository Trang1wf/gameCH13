# Menu Layout Fix 05 — 2026-12-06

Applied after review of the user's second in-engine screenshot.

## Root cause

The previous UI displayed the full title reference image as a TextureRect. That source included the creator mark, HIT PRESENTS, title lettering, and a photographic corridor background in one opaque image. Its content therefore scaled and overlapped the real 3D corridor/menu panel instead of behaving as a clean transparent title lockup.

## Changes

- Generated a transparent typography-only title lockup from the approved CĂN HỘ 13 title artwork. The artwork contains only the stone-textured title, red 13, and ĐÊM TRỞ VỀ line; the poster/corridor background is not rendered over the 3D scene.
- Separated the red HIT H emblem into its own transparent asset.
- Added a separate centered HIT PRESENTS label below the emblem.
- Positioned the title lockup in its own upper band (y=112, 680x183 at 1600x900).
- Moved the 390x360 menu panel down to y=330, leaving clear space after the subtitle.
- Kept the six button actions, dark panel styling, 3D corridor, rain, and audio setup.
- Positions and dimensions are scaled relative to the actual viewport size.

## Validation

ZIP integrity and asset references can be checked statically. Godot is not installed in this environment, so GDScript parsing and the visual result still require the user's F5 run in Godot 4.x.
