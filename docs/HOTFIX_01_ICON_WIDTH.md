# HOTFIX 01 — Godot Button icon width

Date: 2026-12-07
Target: Godot 4.7.2 stable

## Runtime error reported

`_build_inventory_ui()` attempted to assign `button.icon_max_width = 42`. In Godot 4.7.2, `icon_max_width` is a Button **theme constant**, not a native `Button` instance property. Godot therefore reported an invalid property assignment while the opening scene was constructing its inventory UI.

## Fix

Replaced the invalid property assignment with:

```gdscript
button.add_theme_constant_override("icon_max_width", 42)
```

This sets the theme constant through the `Control` theme override API rather than trying to assign a nonexistent instance property.

## Scope

Only this faulty line and a clarifying code comment were changed in `scripts/opening.gd`. The previous `CAN_HO_13_OPENING_BUILD_01.zip` remains untouched. This package is the corrected replacement candidate.

## Verification status

- Confirmed the bad assignment no longer exists in project scripts.
- Confirmed the theme override is present once.
- Confirmed ZIP integrity after packaging.
- **Not runtime-verified in this environment**: Godot 4.7.2 executable is not installed here, so the project has not been launched headlessly or visually by the assistant. Please use the project's Godot 4.7.2 editor to verify this hotfix; if a new error appears, send the first red error line and I will address that exact next issue.
