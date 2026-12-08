# Build 02 – Static QA Report

Date: 07/12/2026  
Result: **Static checks passed for the recorded checks; runtime QA is not performed.**

## Checks completed in the production container

| Check | Result |
|---|---|
| Literal `res://` references in scripts/scenes/resources/config | 124 references / 109 unique paths; 0 missing |
| Duplicate GDScript function declarations | 0 duplicate function declarations across the 4 active scripts |
| GDScript lexical token scan (Pygments GDScript lexer) | 0 lexer Error tokens across `brand_intro.gd`, `main_menu.gd`, `opening.gd`, `survival_system.gd`; not the Godot parser |
| Delimiter/string balance scan | No unmatched brackets, braces, parentheses or strings in active scripts |
| Project startup scene | `res://scenes/brand_intro.tscn` retained |
| Survival autoload | `SurvivalSystem="*res://scripts/survival_system.gd"` present in `project.godot` |
| Main menu scene file | Byte-identical to Opening Build 01 + Hotfix 01 base |
| Brand intro scene and script | Byte-identical to Opening Build 01 + Hotfix 01 base |
| Main menu script | Functional Settings additions only; no main-menu visual layout/branding edits |
| Dialogue voices | 8 WAV files; all PCM signed 16-bit, mono, 44.1 kHz; decoded successfully |
| Audio files | 48 WAV/OGG/MP3 files under `assets/`; all decoded by FFprobe 7.1.5 with no decode failures |
| Hiếu model | GLB v2 structure readable; one mesh, one skin, 8 animation clips; file size 2,139,808 bytes |
| Lighter GLTF | External binary and all three texture URIs exist |
| ZIP archive | `unzip -t` passed: no errors detected in compressed data |

## Not completed / not claims

- Godot 4.7.2 import or native GDScript parse.
- Godot editor launch, scene launch or gameplay.
- Runtime sound playback, voice timing or audio mix verification.
- GLB visual orientation/scale/material/collision verification in-engine.
- Pause/settings/fullscreen/resolution runtime behavior.
- Window smoking character framing and cigarette prop placement runtime view.
- GPU/VRAM measurement or FPS benchmark.

The production container has no Godot 4.7.2 executable. Pygments, file-format checks, FFprobe and static path scans are only preliminary source checks, not a replacement for Godot's parser/importer or a real playtest. This build is a production candidate, not runtime-approved or finally accepted.


## User screenshot follow-up — Hotfix 02

The user supplied a Godot editor screenshot showing five compile errors in `scripts/opening.gd` (line 1144 type inference, `blur_material` undeclared at lines 1787/1792, line 2169 type inference, and line 2729 type inference). These five reported causes were patched in the Hotfix 02 copy. See `HOTFIX_02_GDSCRIPT_TYPE_AND_SCOPE.md`.

Post-patch static checks: 0 Pygments GDScript lexer Error tokens, 0 duplicate function declarations in `opening.gd`, and 109 unique literal `res://` paths with 0 missing. **The native Godot 4.7.2 parser and runtime were not available here; do not mark this as Godot-compiled or runtime-passed.**
