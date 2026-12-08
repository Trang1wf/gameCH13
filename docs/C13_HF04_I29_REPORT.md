# CĂN HỘ 13 — I29 patch report

Base: C13_HF04_I28.zip (uploaded by user)
Changes made in scripts/opening.gd:
- Moved the notebook and keyring to positions fully inside the desk top footprint.
- Disabled the floating yellow interaction marker; raycast prompts and E interactions remain.
- Spread the wall clock, air conditioner, and picture along the east wall.
- Added a dedicated 5-second auto-dismiss for the faulty bathroom switch subtitle.
- Changed inventory to a 3-column slot grid, clarified Tab open/close hint, and removed the mouse close button.
- Reversed the dining cabinet's facing rotation.
- Repositioned and uniformly rescaled toilet, shower stall, sink, bath mat, and their collision proxies.
- Replaced capsule/sphere-like lighter flame geometry with tapered low-poly cylinder/cone geometry.
- Added a subtle warm bedside light.

Validation:
- ZIP integrity is checked after packaging.
- Source-level replacement anchors were required to match exactly once.
- Godot runtime validation was not performed in this environment; please run with Godot 4.7.2 and inspect bathroom model orientation/fit in-game.
