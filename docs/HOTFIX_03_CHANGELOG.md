# CĂN HỘ 13 – Opening Build 02 Hotfix 03

## Fixes based on the user's Godot 4.7.2 screenshots

1. **Crash during the window-smoking cinematic**
   - Removed the unsupported assignment of `ParticleProcessMaterial` to `CPUParticles3D.process_material`.
   - Configured the CPU particle node through its native `direction`, `spread`, `gravity`, `initial_velocity_min/max`, `scale_amount_min/max`, `color`, `visibility_aabb`, and `mesh` properties.
   - The screenshot's runtime error was: `Invalid assignment ... 'process_material' ... on ... 'CPUParticles3D'`.

2. **Laptop display alignment**
   - Moved the video QuadMesh from the keyboard deck to the inclined screen surface of the supplied `laptop_01.glb`.
   - Current local placement: `(0.0, 0.096, -0.116)`, with a `-20°` X rotation and a `0.292 × 0.145 m` display plane.
   - Increased emission so the screen is readable without changing the laptop model.

3. **Keyboard typing sound**
   - Added `office_keyboard_mix.wav`, a normalized working copy derived from the user's `sfxmint-office-keyboard-71.wav`.
   - The original user recording is not overwritten.
   - The working copy loops during the desk/narration phase and is mixed independently at `-1.5 dB`, not attenuated with room ambience.
   - Playback is stopped when the laptop is closed.

4. **Moonlight through the window**
   - Added a cool, broad `SpotLight3D` beam aimed from the window toward the room, plus a cool window fill and a subdued directional moonlight source.
   - This is a scene-lighting change; the final light patch and shadow appearance still need visual verification in Godot on the user's renderer.

5. **Air conditioner / bookshelf overlap**
   - Moved the air conditioner away from the tall bookshelf to a separate section of the east wall.

6. **Narration spoiler removed**
   - Replaced the final opening narration line that hinted at the upcoming phone call.
   - New line: `Đêm đã khuya. Mưa vẫn rơi ngoài cửa sổ, còn Hiếu cố gắng khép lại một ngày làm việc dài.`
   - The story introduction no longer announces that a phone will ring.

7. **Sleep pacing and nightmare presentation**
   - Lengthened the falling-asleep sequence with several gradual focus/blur transitions and a short quiet interval before black.
   - Improved the nightmare reveal with a tension drone, whisper, heartbeat, low growl, ear-ring effect, HorrorScreenFX `jumpscare` event, animated image scale/position, brief flashes/flickers, and a controlled fade-out.
   - Restores the one-shot sound-player levels after the scare.
   - The supplied face image remains a dream-only reference; it is not identified as Hạnh.

8. **Window centering warnings**
   - Replaced integer division when centering a windowed resolution with explicit floating-point half-size calculations and `floori`, avoiding the warning about discarded decimal parts.

## Not changed

- The HIT MASTER intro and main-menu visual design remain unchanged.
- The original eight dialogue lines and their order remain unchanged.
- The opening remains first-person; no FPS hands were added.
- The current Hiếu GLB does not contain a dedicated smoking animation. The window shot remains a provisional static/Idle showcase with a cigarette prop and particles.
- No later chapters were added.
