# C13_HF04_I10 – CCCD props and jammed-door interaction

## Changes
- Updated the in-game character ID card texture with the user's supplied portrait and details:
  - Full name: LÊ THẾ HIẾU
  - Date of birth: 02/12/1999
  - Gender: NAM
  - Hometown: BẮC NINH
  - CCCD number remains masked in the game prop.
- Added the user's supplied wooden-door creak audio to `assets/audio/opening/door_wood_jam_user.mp3` (6.74 seconds as decoded by pydub).
- Added a dedicated `DoorWoodJam` AudioStreamPlayer and loads the new sound.
- When the player targets the room door and presses E for the first time, it plays the supplied creaking sound and displays the subtitle:
  “Hình như cửa đã bị kẹt, không thể mở được.”
- After the initial jammed-door beat, the existing inventory/key checks remain in place; the player can continue the existing progression and attempt to open the door with the key after collecting the required personal items.

## Static checks
- The new audio path and updated ID texture exist in the project.
- All literal `res://` references in `opening.gd` resolve to files in the project.
- No duplicate GDScript function names were introduced.
- ZIP CRC verification passed after packaging.

## Runtime verification
Godot 4.7.2 is not installed in this build environment. The new interaction, sound playback, subtitle timing and door progression are therefore not runtime-tested here. The build is a source/resource update, not a claim of verified in-engine acceptance.
