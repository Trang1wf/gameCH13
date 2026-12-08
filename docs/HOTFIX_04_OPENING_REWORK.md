# HOTFIX 04 – Opening Rework (iteration 1)

Date: 2026-12-07
Base: Opening Production Build 02 – Hotfix 03

## Changes in this iteration
- Added HIT-provided ghost howl MP3 and scare impact WAV to `assets/audio/opening/`.
- Added HIT-provided `cigarette_low_poly.glb` to `assets/models/smoking/`.
- Wired howl and impact sounds into the nightmare sequence; added a longer gradual reveal, longer pre-reveal pause, and brief camera shake synchronized with the apparition.
- Increased narration typewriter duration for readability.
- Replaced the smoking cigarette's procedural-only visual with the supplied GLB when it loads, retaining a procedural fallback.

## Not yet verified / still pending
- Godot 4.7.2 is not available in this execution environment; native import, parser, scene runtime, rendering, collision, audio mix, and input have NOT been tested.
- Laptop display and keyboard audio remain to be diagnosed in runtime; this iteration does not claim they are fixed.
- Phone ringtone, lighter interaction, cigarette interaction/hand animation, subtitle timing in the smoking cinematic, moonlight exposure, and the dream face crop still require runtime inspection and further fixes.
- A dedicated crying sound has not yet been supplied/selected; the existing whisper layer remains in use.

## Safety / preservation
- Hotfix 03 source archive is preserved unchanged.
- No canon story lines or character names were changed.
