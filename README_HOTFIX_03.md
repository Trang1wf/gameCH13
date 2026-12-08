# CĂN HỘ 13 – OPENING BUILD 02 HOTFIX 03

This hotfix addresses the latest user-reported issues from Godot 4.7.2:

- crash in the smoking cinematic caused by an invalid `CPUParticles3D.process_material` assignment;
- laptop video plane being placed on the wrong surface;
- inaudible keyboard foley;
- weak/no visible moonlight through the window;
- narration hinting at the upcoming Trang phone call;
- short, static nightmare reveal without a sufficient horror sound/effect build;
- air conditioner placed too close to/overlapping the bookshelf;
- integer-division warnings when centering windowed resolutions.

## Open

1. Extract the ZIP to a new folder; do not overwrite older builds.
2. Open Godot 4.7.2 Stable.
3. Import `CAN_HO_13_OPENING_PRODUCTION_BUILD_02/project.godot`.
4. Wait for import to complete and press F5.
5. Re-test the opening, especially laptop display/keyboard audio, bedroom moonlight, sleep/nightmare, and the window-smoking cinematic.

## Validation boundary

The archive and static checks are performed before delivery. The assistant's build environment does not include Godot 4.7.2, so native import/parser and runtime testing are not claimed as passed. Please report the first red Debugger error and the scene where it occurs.

Detailed changes: `docs/HOTFIX_03_CHANGELOG.md`.
Static QA limitations: `docs/HOTFIX_03_STATIC_QA.md`.
