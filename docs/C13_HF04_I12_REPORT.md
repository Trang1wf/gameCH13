# C13_HF04_I12 – Window interaction, ID portrait, and handbook pickup

## Changes
1. Corrected the interaction split:
   - `E` at the window frame now attempts to open the **window** and shows: “Cửa sổ hình như đã bị kẹt, không thể mở ra được.”
   - `E` at the apartment entrance door remains a separate door interaction and its subtitle explicitly says “cửa ra vào”.
   - The cigarette/lighter pickup and smoking sequence now has its own small interaction target on the windowsill, so it no longer shares the window-frame interaction.
2. Replaced the old apartment-window image on the in-game ID card with the user-provided portrait (blue background, white shirt and tie). Existing character details remain: LÊ THẾ HIẾU, 02/12/1999, Nam, Bắc Ninh; ID number remains masked in the public-facing in-game prop.
3. Removed the handbook from the starting inventory. A physical low-poly handbook now rests on the bookshelf. The player must look at it and press `E` to collect it; after that, equip it from TAB and press `F` to open.

## Static checks
- No duplicate GDScript function names found.
- All literal `res://` paths referenced by `opening.gd` exist.
- The window and entrance door have distinct interaction IDs and subtitle strings.
- The notebook is no longer added to inventory at startup and is instead registered as a world pickup.

## Runtime verification
Godot 4.7.2 is not installed in this environment. The interaction areas, visual placement on the shelf, ID card rendering, and handbook flow still require a runtime pass in the Godot editor. This package is not represented as runtime-accepted.
