# C13_HF04_I11 – In-game Handbook

## Added
- A new `SỔ TAY HƯỚNG DẪN` inventory item is available from the start of the opening sequence.
- The inventory shows the new notebook slot. Selecting it and choosing `LẤY` equips a small procedural low-poly notebook in the player's hand.
- Press `F` while holding the notebook to open a two-page handbook overlay. Press `F` again to close it.
- Mouse wheel up/down changes the spread. The handbook has five content pages:
  1. Basic movement and interaction controls (WASD, E, mouse).
  2. Sprint, inventory, item selection and F key.
  3. Lighter and cigarette functions, stress recovery and conserving cigarettes.
  4. Suggested in-game locations for personal items, lighter and cigarettes, based on existing room props.
  5. Survival and resource-management tips.
- Each page spread includes simple visual key/item illustrations made from in-game UI typography and symbols. No external notebook asset is required.

## Static checks
- All literal `res://` references in `opening.gd` resolve.
- No duplicate function names were introduced.
- The notebook starts in the inventory, can be equipped, and has F open/close and mouse-wheel page navigation code.

## Runtime verification
Godot 4.7.2 is not installed in this environment. The GDScript changes, UI layout, Label3D notebook prop, input handling and page navigation have not been runtime-tested in the Godot editor. ZIP CRC is checked after packaging; no claim of runtime acceptance is made.
