# HOTFIX 02 — GDScript type inference and shader scope

Date: 07/12/2026  
Base: CĂN HỘ 13 Opening Production Build 02  
User-reported errors: screenshot `image(20261207-045029).png`

## Errors addressed

1. `opening.gd` story narration line: explicitly typed `STORY_INTRO_LINES` as `Array[String]` and the selected narration line as `String`.
2. Nightmare wake transition: `blur_material` was a local variable in `_close_laptop_and_sleep()` and therefore was not in scope inside `_play_nightmare_sequence()`. The nightmare function now reacquires the `ShaderMaterial` from `blur_rect.material`, checks it for null, and only then sets the blur parameter / creates the blur tween.
3. Footstep variation: explicitly typed the variants array as `Array[String]` and the selected file path as `String`.
4. Display resolution: explicitly typed the resolution list as `Array[Vector2i]` and the selected value as `Vector2i`.

## Static checks after patch

- GDScript lexer Error tokens: 0 (Pygments lexer; not the native Godot parser).
- Duplicate function declarations in `opening.gd`: 0.
- Literal `res://` references scanned across scripts/scenes/resources/config: 109 unique paths; 0 missing.
- The five errors shown in the user's screenshot have corresponding code fixes.

## Not verified

Godot 4.7.2 native import, parse, editor launch and gameplay were not run in this environment. This hotfix must still be imported and run in Godot 4.7.2 on Windows to confirm the editor's error panel is clear. If a new error remains, capture the first red error plus its line number and stack trace.
