# Hotfix 03 – Static QA report

## Completed static checks

- Confirmed the crash-causing `cigarette_smoke.process_material` assignment is absent.
- Confirmed CPU particle setup uses direct `CPUParticles3D` properties.
- Confirmed the laptop display plane is positioned on the inclined display surface, not the keyboard deck.
- Confirmed the keyboard mix asset exists and is referenced by the opening script.
- Confirmed the narration no longer includes the line announcing the upcoming phone call.
- Confirmed the moonlight spotlight node is present in the room-lighting builder.
- Confirmed the nightmare sequence references the tension drone, whisper, dread stinger, heartbeat, growl, ear ringing and HorrorScreenFX jumpscare event.
- Confirmed the air-conditioner transform was moved away from the bookshelf transform.
- Confirmed the integer-division window-centering expressions were replaced.
- Project resource-path scan, GDScript project-script lexer scan, ZIP integrity and audio decoding are performed at packaging time; exact counts are included in the handoff report generated with this package.

## Not verified

- Godot 4.7.2 editor import and native GDScript parser.
- Runtime execution of the smoking scene after the CPU-particle change.
- Actual laptop screen alignment from the running camera.
- Audible keyboard mix on the user's speakers/headphones.
- Moonlight projection, light energy, and room exposure in the user's rendering mode.
- Nightmare audio mix, visual timing, and scare impact in runtime.
- Air-conditioner and bookshelf clearance from the running 3D camera.
- FPS, GPU/VRAM, collision and full gameplay regression.

The production container does not have a Godot executable. This is a static hotfix package, not a runtime-approved release.
