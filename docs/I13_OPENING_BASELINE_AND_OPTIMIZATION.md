# CĂN HỘ 13 – I13: Opening baseline for Chapter 1

## What changed
- Replaced the native confirmation dialog for CHỌN CHƯƠNG with an in-game stage-selection overlay that matches the main menu.
- Stage list:
  - PHẦN MỞ ĐẦU – ĐÊM TRỞ VỀ: always replayable; status changes to ĐÃ HOÀN THÀNH after the full opening narration ends.
  - CHƯƠNG 1: locked until the opening is completed. Completion writes a separate persistent unlock marker.
- The completion and Chapter 1 unlock markers are stored under `user://` and are not cleared when replaying the opening or returning to the menu.
- Chapter 1 shows as unlocked after completion and responds to selection with an explicit message that its gameplay is still being developed. No fake Chapter 1 gameplay or placeholder scene is launched.
- Continue remains separate from Chapter Select and continues to use the existing checkpoint restoration path.
- The opening scene, dialogue, smoking shot, camera, inventory and interaction content were not intentionally modified in this release.

## Performance / preservation
- The project already uses Godot's `gl_compatibility` renderer, a reasonable compatibility baseline for the project's low-poly scene.
- No global resolution reduction, aggressive shadow removal, texture downscaling or gameplay changes were forced; those could visibly damage the approved opening.
- Keep the opening as the baseline scene for Chapter 1 development. Reuse assets/materials/audio already loaded by the opening rather than duplicating large copies.
- For Chapter 1, prefer static meshes for furniture, baked/static lighting where practical, limited real-time shadows, compressed textures/audio, and avoid per-frame scene-tree searches or unnecessary `_process()` loops.
- Test at 1600x900 on the target RTX 3060 machine. Record average FPS and memory before and after each chapter addition; do not claim performance gains without an actual runtime profile.

## Validation
- ZIP CRC and source-level checks passed.
- Godot 4.7.2 is not installed in this packaging environment, so project import, GDScript parser validation and runtime FPS profiling were not performed here.
