# Handoff report – Opening Production Build 01

Date: 2026-12-07
Build: `CAN_HO_13_OPENING_BUILD_01.zip`
Target: Godot 4.7.2 Stable on Windows
Status: **Production candidate for user-side Godot import/runtime test. Not final acceptance.**

## Implemented in source project

- Preserved original HIT MASTER studio intro and main-menu presentation.
- Main-menu launch view's font, layout, background, composition, artwork and branding remain unchanged. Code comparison against the original main-menu script shows only additions for brightness/mouse sensitivity/FPS settings and changing BẮT ĐẦU from a status popup to the playable opening scene.
- Constructed a 5.2 × 4.6 m low-poly bedroom with a 2.7 m ceiling and separate zones for bed, bedside table, desk, chair, wardrobe and door/window; selected supplied furniture GLBs are placed at measured scales.
- Added dark wood floor texture, subtle plaster wall texture, rain window, outside silhouette, dark nighttime world environment, warm local lights and cool window light.
- First-person seated work position; E closes laptop via static model-state swap, then screen fades/defocuses into first-person wake-up at the bed. No character animation, rig or FPS hands.
- Phone ringtone, E pickup, real-scale held phone fallback with incoming/call screen, eight dialogue voice files and matching subtitle text.
- The source dialogue text and voice-file order match. Water drip and slippers are sequenced after line 4; three knocks are sequenced after line 7; line 8 concludes Trang's call. Hiếu calls back, receives no answer, and only then phone is put into inventory.
- Static Hiếu model showcase with frontal and oblique/side camera angles; no rig/animation.
- World pickups for wallet, ID card and keys, TAB inventory, mouse-wheel cycling, slot selection, LẤY/CẤT/XEM/DÙNG actions, held-item visual and key/door interaction.
- Pause menu redesigned and pause settings added. Settings cover brightness, mouse sensitivity, FPS limit, audio groups and fullscreen.
- Active project stores only the selected 21 imported furniture GLBs; unused source models and full user packages are preserved in the separate resource library, not deleted.
- Hiếu original GLB preserved separately. Active static optimized copy: approx. 13.0 MiB, 203,998 triangles, textures 2048² + 1024² + 1024². Original: approx. 23.2 MiB, ~491k triangles, three 4096² images. This reduces the static model's geometry and texture memory while retaining a full-resolution 2K face/body texture.

## Static checks performed

| Check | Result |
|---|---|
| Runtime `res://` reference scan across scripts/scenes/config | 90 references, 0 missing |
| GDScript lexical token scan | 0 Pygments Error tokens across the three scripts; not a Godot parser |
| Active WAV format | 15 WAV files inspected; standard RIFF PCM, 16-bit, 44.1 kHz |
| Dialogue files | 8 WAV files, mono, 44.1 kHz, 16-bit |
| Active imported furniture models | 21 GLB files present |
| Main-menu visual-preservation diff | Only Start behavior / settings functionality changes; no title/menu visual layout/art/font/background edits |
| Original resources | Original project ZIP, furniture pack ZIPs, original audio and Hiếu GLB retained in separate resource library |
| Package archive | Verified after final archive creation; see the delivered ZIP and current report |

## Not yet verified (must be checked in Godot 4.7.2)

- Godot import and native GDScript parser result.
- First launch of studio intro → menu → opening scene.
- Actual furniture orientation and visual scale from in-engine camera (dimensions were measured statically but not visually runtime-tested).
- Laptop facing direction, world collision, interaction ray, highlight and prompt at actual resolution.
- Phone pickup/held visual placement; subtitle readability and voice playback.
- Pause, inventory, mouse wheel, item take/stow/inspect/use and exit-door unlock interactions.
- Performance/FPS and any GPU/VRAM spikes.
- Audio mix perception and exact voice recording content against script. File ordering and subtitle text are mapped to the source script, but each clip was not manually listened through in the engine.

The build environment used for this handoff has no Godot 4.7.2 or Blender executable. No claim is made that the project has been runtime-tested or that FPS targets have been reached.

## Known non-blocking polish items

- The original smartphone GLB is archived and not imported due `EXT_meshopt_compression` / `KHR_texture_basisu` import risk; a detailed 75 × 150 mm low-poly fallback phone is in the scene.
- The laptop asset is a single static open model. Laptop close is a static swap to a closed model, not a hinge animation.
- The opening work beat would benefit from quiet late-night typing SFX. Suggested CC0 source: https://sfxmint.com/sounds/office-keyboard-77. Not included because direct download was not accessible in the build environment.
- Check the license/source for user-supplied `menu_rain.wav` and the Freesound three-knock clip before public/commercial release.
- Total playtime is not fixed by an idle timer. It depends on how long the player observes/collects items; user must assess pacing.

## User test instructions

1. Extract `CAN_HO_13_OPENING_BUILD_01.zip` to a new folder.
2. Import the extracted `project.godot` in Godot 4.7.2.
3. Wait until the import completes, then press F5.
4. Check intro and original main menu, then BẮT ĐẦU.
5. In the opening: press E to close laptop; wait through wake-up; aim at phone and press E; listen to the full call; press E to call back; after window cinematic, move to desk and collect wallet, papers/ID and keys; use TAB; select keys and LẤY; aim at exit door and press E.
6. Press ESC and test pause/settings. Try sliders, fullscreen, mouse sensitivity, audio and FPS cap.
7. Send screenshots of the first error in Godot's Debugger/Output and note where it occurs. Do not send only the total red-error counter; the first error and stack frame are most useful.
