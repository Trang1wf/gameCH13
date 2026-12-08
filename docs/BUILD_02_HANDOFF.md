# CĂN HỘ 13 – Opening Production Build 02

Ngày tạo: 07/12/2026  
Base: Opening Build 01 + Hotfix 01  
Engine target: Godot 4.7.2 Stable / Windows  
Trạng thái: **Static-checked production candidate; chưa runtime-approved.**

## 1. Quyết định kế thừa

- Dùng nhánh Opening Build 01 + Hotfix 01 vì nhánh này có nền mở đầu, inventory, phone held view, ID, Pause và Settings.
- Không dùng Preview 02 hoặc Stage 03 làm base.
- Giữ nguyên bản HIT MASTER intro và các scene giao diện main menu. Script main menu chỉ thay/đắp các chức năng Settings, giá trị và Apply/Cancel/Restore Defaults; không thay title lockup, font, background, composition hoặc branding.
- Stage 03 chỉ cung cấp SurvivalSystem, HorrorScreenFX, audio mới, ảnh nightmare và props hút thuốc.
- Không đưa tài nguyên từ HUYẾT NGẢI vào project.

## 2. Những phần đã chỉnh trong source project

### Phòng và model

- Room shell dự kiến 6.0 × 5.4 m, ceiling 2.7 m, north window, south entrance.
- Bed/sleep area west; desk/work area east; storage against south wall; window/cigarette still-life north; central walking lane preserved.
- Selected imported furniture GLBs retained in `assets/imported/`; floor and wall textures in `assets/textures/`.
- Chair rotated 180 degrees so its high backrest faces away from the desk; laptop remains oriented toward the seated position.
- Correct new CĂN HỘ 13 Hiếu GLB is at `assets/models/characters/hieu_2k_13_game.glb`; the supplied GLB contains one skin and 8 clips (`Button`, `Idle`, `Opening`, `Phone`, `Picking`, `Running`, `Taking`, `Walking`). The cinematic shot uses the built-in `Idle` clip where available; no new rigging or mocap is added.
- Collision proxy boxes exist for bed, nightstand, desk, chair, bookshelf, wardrobe, dresser, plant, walls, window, and exit door. They require in-engine visual/collision verification.

### Opening narrative / presentation

- `HIẾU — 27 TUỔI` title card.
- Six short narrator-text passages introduce Hiếu, 27, office work, living separately after family conflict, Trang remaining at An Lạc, mother missing for 13 years, and the unexpected call. No voice-over narrator was added.
- Story passages use typewriter reveal and wait for E/left click. First click reveals all current text; next click advances. They do not auto-advance.
- Laptop uses a SubViewport with an original animated night-video interface. Keyboard loop uses `assets/audio/opening/office_keyboard.wav`.
- Work → laptop close-state swap → first-person bed/sleep view → gradual blur drift → supplied nightmare face → wake sharpens → phone ringtone.
- Optional clock interaction shows `01:00 AM`, without a new dialogue or story event.

### Phone / dialogue / item flow

- Phone is picked up with E and shown as a first-person held prop; no FPS hands required.
- Eight original lines remain in original order, with voice files `OPENING_01_TRANG.wav` to `OPENING_08_TRANG.wav`.
- Water drip and slipper dragging after line 4; three knocks after line 7; line 8 closes Trang's call.
- Callback happens after the call disconnects. The phone is stowed after unanswered callback.
- Wallet, ID and keyring remain world pickups, with inventory actions LẤY/CẤT/XEM/DÙNG and ID inspection view. Key must be taken out before unlocking the apartment door.

### Survival / mental state

- Shift sprint; stamina drain 17/s; sprint speed 4.75 m/s vs 2.8 m/s walk; stamina regen 14/s after 1.15 s delay; at zero, sprint remains locked until 20 stamina.
- Fast breathing plays when exhausted and continues briefly after sprint stops; wood footsteps use three randomized variants.
- Mental and Panic are managed by `SurvivalSystem` autoload; Stamina remains in the player controller.
- Nightmare: mental -35, panic +58. Trang call: mental -10, panic +22. Failed callback: panic +12 only. Cigarette: mental +20, panic -8.
- 3 cigarettes start; window cigarette scene consumes one. Cigarettes and lighter transfer from the physical window prop to inventory; hidden world props prevent duplication.
- Mixed hallucinations use audio and HorrorScreenFX. Mental 0 uses stronger distortion while retaining control. Core mission items are not altered by hallucinations.

### UI / settings

- Pause panel has Continue, Settings, Restart and Return to Main Menu.
- Shared ConfigFile path: `user://canho13_settings.cfg`.
- Settings include brightness, sensitivity, master/music/voice/ambience/rain volume, FPS dropdown (30/60/90/120/144/unlimited), resolution dropdown, Low/Medium/High quality option, fullscreen, and language selection.
- Sliders show numeric values. Apply saves and applies values; Cancel discards drafts; Restore Defaults resets the draft to defaults. Main menu and opening use the same saved settings.
- Quality currently changes MSAA, glow and HorrorScreenFX shader quality; it is not a fully profiled graphics preset yet.

## 3. Static verification performed

- 124 literal `res://` references (109 unique): no missing paths.
- No duplicate function declarations in the four active GDScript files; Pygments reports zero lexer Error tokens. This is not the Godot parser.
- 48 WAV/OGG/MP3 assets decoded successfully with FFprobe; all eight voice lines are PCM16 mono 44.1 kHz.
- 39 GLB files have valid GLB headers and declared file lengths; user Hiếu model has one mesh, one skin and eight animation clips.
- Vintage lighter GLTF references its `.bin` and all three texture images successfully.
- Main menu scene, HIT MASTER intro scene and intro script are byte-identical to the Opening Build 01 + Hotfix 01 base.

## 4. Known limitations

- No Godot 4.7.2 or Blender executable in production environment. No runtime tests were run.
- The static Hiếu model's 1.70 scale and cinematic composition are provisional and need visual calibration in Godot.
- No dedicated smoking animation exists in the supplied model; the scene uses the built-in `Idle` clip + cigarette prop + ember + smoke particle as a provisional cinematic approximation.
- Cigarette pack remains procedural. Original Blender case is archived but not converted.
- Smartphone GLB remains an importer-risk archive asset; project uses a fallback phone prop.
- Laptop open/closed states are model swaps, not a hinge animation.
- English language selection applies to main-menu strings but opening narrative/dialogue and many opening UI labels remain Vietnamese.
- FPS, rendering quality, sound mix, scale, lighting, collision feel and all input paths require Windows runtime verification.

## 5. User-side runtime test order

1. Import `project.godot` in Godot 4.7.2 and wait for import.
2. F5: verify HIT MASTER intro and original main menu visuals.
3. Open Settings: test each slider's visible number; FPS and resolution dropdowns; quality; fullscreen; Apply, Cancel and Restore Defaults. Reopen Settings to confirm persistence.
4. Start opening. Verify room scale, chair orientation and laptop screen; typewriter subtitles; E/left-click progression; keyboard audio.
5. Test laptop close, sleep/blur, nightmare, wake-up, ringtone, phone pickup and all eight dialogue lines in order.
6. Verify water/slippers after line 4, three knocks after line 7, callback after line 8, then the window smoking cutaway.
7. Verify HUD, Shift sprint, stamina drain/recovery, breathing after stopping, mental effects and cigarette count.
8. Collect wallet, ID, keys; test TAB, mouse wheel, LẤY/CẤT/XEM/DÙNG, ID inspection and key-door interaction.
9. Test pause, settings from pause, resume, restart and return to menu.
10. Record first Debugger error and Output stack trace; record FPS in room and during the nightmare/cinematic. Do not report only total red-error counter.

The opening remains **not accepted** until HIT completes this runtime review and confirms acceptance.


## Hotfix 02 — user screenshot compile errors

This ZIP includes the follow-up fixes for the five GDScript errors shown in the user's 07/12/2026 editor screenshot. Details and exact fixes are in `docs/HOTFIX_02_GDSCRIPT_TYPE_AND_SCOPE.md`. Import in Godot 4.7.2 and check the Debugger again; native parser/runtime confirmation remains pending.
