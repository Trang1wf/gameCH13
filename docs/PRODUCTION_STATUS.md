# Production status – 2026-12-07

## Current approved stage

Opening stage of CĂN HỘ 13 – ĐÊM TRỞ VỀ only. Chapter 1–6 remain out of scope until HIT accepts the opening.

## Current candidate

- **Build 02:** `CAN_HO_13_OPENING_PRODUCTION_BUILD_02.zip`
- Base branch: Opening Build 01 + Hotfix 01.
- Survival systems and HorrorScreenFX resources are merged from Stage 03 as an overlay, not used as the project base.
- HIT MASTER intro and main-menu presentation retained.
- Build status: static-checked candidate; not runtime-approved.

## Production rules

- Keep main-menu artwork/font/layout/background/composition/branding unchanged; only add functionality.
- Use the correct CĂN HỘ 13 Hiếu model; never import HUYẾT NGẢI character assets.
- Preserve source story and original dialogue order.
- Preserve user originals and third-party asset licenses.
- Distinguish stored, imported, placed and runtime-tested resources.
- Do not begin Chapter 1 before user acceptance of the opening.

## Validation

Static path scan: 124 references / 109 unique, 0 missing. No duplicate function declarations; Pygments lexical scan has 0 Error tokens across active scripts. All 48 WAV/OGG/MP3 files decode with FFprobe; all eight voice files are PCM16 mono 44.1 kHz. ZIP integrity is checked after packaging. No Godot 4.7.2 executable is available in the production environment, so native parsing, editor import, scene launch, audio playback, collision, fullscreen/settings behavior and FPS are not verified. See `BUILD_02_QA_REPORT.md`.
