# C13_HF04_I09 – Cigarette, inventory, ID card and debugger fixes

## Changes
- Cigarette in the Hiếu cinematic is now attached to the `mixamorig:RightHand` bone using `BoneAttachment3D`, instead of being positioned at a fixed point on the character root. This prevents the cigarette prop from floating independently of the hand.
- Reduced cigarette smoke to a small, slow wisp close to the hand: lower particle count, velocity, spread, upward acceleration and size.
- The inventory `DÙNG` button now directly calls `SurvivalSystem.use_cigarette(true)` when cigarettes are selected. On success it consumes one cigarette, restores 20 mental points, reduces panic by 8, refreshes HUD and inventory, and shows feedback. It no longer only takes the item into the hand.
- Rebuilt `id_card_front.png` with the user's supplied portrait image and the requested in-game character details: Hiếu, date of birth 02/12/1999, hometown Bắc Ninh. The CCCD is more heavily masked (`0031 •••• ••••`) rather than storing the partial personal identifier verbatim.
- Replaced unbounded tween loops with finite 10,000-cycle loops in the laptop screen and lighter flicker effects to address the debugger's infinite-loop warning.
- Fixed integer division in main-menu window centering by changing division by integer `2` to floating-point `2.0`.

## Static checks
- All changed resource paths exist.
- ZIP CRC verified after packaging.
- The uploaded portrait was composited into the ID-card texture.

## Runtime verification
Godot 4.7.2 is not installed in this build environment. Therefore GDScript parsing, skeleton attachment orientation, in-game cigarette use feedback, and whether the two debugger warnings disappear must still be verified by running the project in Godot. The code changes target the identified causes, but runtime acceptance is not claimed.
