# CĂN HỘ 13 – Menu Layout Fix 06

## Changes
- Moved the six-button menu panel down to Y=410 (1600x900 reference viewport) so it no longer overlaps `ĐÊM TRỞ VỀ`.
- Reduced the title lockup to 626x169 and positioned it at Y=143.
- Added a subtle offset black texture shadow behind the transparent title artwork.
- Increased opacity of existing non-transparent title-art pixels while preserving fully transparent grunge cutouts, preventing the corridor and fluorescent lights from showing through the lettering.
- Shifted physical fluorescent fixtures away from the center of the title composition.
- Slightly reduced ambient and directional fill light and increased the UI vignette to improve title contrast.

## Validation
- Checked project file paths and ZIP contents.
- Checked the title PNG alpha channel and script settings.
- Godot runtime validation has not been performed in this environment; import and F5 verification must be done in Godot 4.x on the user's computer.
