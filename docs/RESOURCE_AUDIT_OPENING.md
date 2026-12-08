# Opening-stage resource audit – 2026-12-07

Status key:
- **Original received**: original user-supplied/source file preserved.
- **Staged**: copied or converted for possible project use.
- **Imported/placed**: referenced by the active opening project or its scene code.
- **Runtime verified**: only used after a Godot run; none of the opening gameplay assets are marked runtime-verified in this handoff.

## 1. Active opening assets

| Category | Resource | State | Notes |
|---|---|---|---|
| Base project | `CAN_HO_13_INTRO_HIT_MASTER_REVISION_03.zip` | Original preserved | Active project extracted from this base; original ZIP stored in `RESOURCE_LIBRARY/Original_Project/` |
| HIT MASTER intro | `scenes/brand_intro.tscn`, `scripts/brand_intro.gd` | Preserved | Original intro presentation retained |
| Main menu | `scenes/main_menu.tscn`, `scripts/main_menu.gd` | Preserved + functionality added | Main-menu visual layout, typography, artwork and background unchanged; Start action now opens the opening scene; settings features expanded |
| Bedroom furniture | Selected 21 GLB models | Imported/placed by scene script | Bed, nightstand, lamp, wardrobe, curtains, desk, chair, laptop, AC, bookshelf, rug, dresser, clock, plant, bench, picture frame, basket, mug, book stack and pillow; 21 model GLBs kept in active imported folder |
| Modular/menu environment | Original modular wall/corridor models | Preserved | Retained for intro/menu and future locations; not all are used in the bedroom |
| Static Hiếu | `Hieu_Optimized.glb` | Optimized + referenced by cinematic scene | Original copy preserved separately; optimized model is about 13.0 MiB, 203,998 triangles, texture images 2048² + 1024² + 1024²; original was about 23.2 MiB and ~491k triangles. Mesh remains static, no rig/animation |
| Smartphone | User-provided compressed GLB | Original preserved, not runtime-imported | Uses `EXT_meshopt_compression` and `KHR_texture_basisu`; procedural low-poly phone fallback is used in the opening scene to avoid import incompatibility. Separate incoming-call and active-call screen textures included |
| Wallet | `wallet.glb` | Imported/placed | On desk; collected into inventory |
| Keyring | `keyring.glb` | Imported/placed | On desk; can be equipped and used at the exit door |
| ID card | `id_card_front.png` + procedural low-poly card mesh | Staged/placed | Only displays approved facts: HIẾU and age 27; no invented ID number, date of birth or address |
| Fonts | BeVietnamPro / Cinzel | Imported and used | BeVietnamPro for Vietnamese UI/subtitles; Cinzel for title styling; OFL texts retained |
| Wall/floor texture | `wall_plaster_subtle.png`, `bedroom_dark_wood_floor.png` | Imported/placed | Rough wall plaster and dark wood floor |
| Call voices | 8 files in `assets/audio/opening/voices/` | Converted/staged and referenced | PCM WAV, mono, 44.1 kHz, 16-bit. Hiếu takes 02 and 06 use the later retakes; originals preserved separately |
| Bedroom rain | `assets/audio/menu_rain.wav` | Referenced | User-supplied bedroom-window rain. Source/license record still to confirm |
| Dark ambience | `sfxmint-horror-ambience-dark-62.wav` | Referenced | SFXMint lists this file as CC0 1.0; source reference: https://sfxmint.com/sounds/horror-ambience-dark-62 |
| Phone ringtone | `phone_ringtone.wav` | Referenced | SFXMint CC0 1.0; source reference: https://sfxmint.com/sounds/office-ringtone-13 |
| Water drip | `sfxmint-water-drip-78.wav` | Referenced | SFXMint CC0 1.0; source reference: https://sfxmint.com/sounds/water-drip-78 |
| Slipper drag | `slippers_dragging.wav` | Referenced | SFXMint lists the source as slippers shuffling on tile, CC0 1.0; source reference: https://sfxmint.com/sounds/footsteps-concrete-95 |
| Three knocks | `three_knocks.mp3` | Referenced | User-supplied Freesound audio; original license/attribution details still need review |
| Callback ringback | `callback_ringback_pcm16.wav` | Staged + referenced | Processed callback tone; call is left unanswered |

## 2. Supplied packages audited and preserved

- `LowPolyBedroomPack_v1.0.zip`
- `LowPolyModernLivingRoom_v1.0.zip`
- `household_goods.zip`
- `low-poly-bedroom-bathroom-furniture-pack-free-3d-assets-assets.zip`
- `Apartment-Interior-Kit-FREE-Sample-CC0.zip`
- `LowPoly_Interiors_MegaKit_Standard_v1.1.2.zip`
- Garage, kitchen, food, city, street-prop and concrete/brick packs supplied earlier.

The four principal furniture packs contain approximately 101 GLB models in total. The opening uses selected room-appropriate assets, not every model. Other models, source archives, formats and previews remain preserved in `RESOURCE_LIBRARY`; they are reserved for other stages or alternative layout choices. No HUYẾT NGẢI/NhanVatHuyetNgai character assets or HUYẾT NGẢI texture packs are used.

## 3. Assets not used in the opening and why

| Resource | Status | Reason |
|---|---|---|
| Remaining furniture GLBs from the four packs | Archived | Duplicate choices, decorative extras or not appropriate to this room; use only if the final room design needs them |
| Garage, kitchen, food and street/city packs | Archived | Not relevant to Hiếu's rented bedroom; keep for later stages if needed |
| Smartphone source GLB | Archived, not imported | Compression extension risk; use fallback phone until compatibility is verified |
| HUYẾT NGẢI character package | Excluded | Belongs to another project and user explicitly said not to use it |
| HUYẾT NGẢI texture sets A/B | Excluded | Belong to another project |
| Rainy-car ambience WAV | Archived, not used | Wrong acoustic setting for a bedroom/window scene |
| Original Hiếu model | Preserved separately | Optimized copy used in scene; original kept untouched |

## 4. Still useful but optional asset

The work-at-laptop beat would benefit from a quiet late-night laptop typing sound. No typing SFX was found in the current supplied archive. Suggested source:

- Gentle Late Night Keyboard Typing 77, 4.4 s, CC0 1.0: https://sfxmint.com/sounds/office-keyboard-77
- Direct MP3: https://sfxmint.com/dl/office-keyboard-77.mp3

This is a polish asset, not a blocker for opening-scene implementation. It can be added after the user supplies the downloaded file or if a later build environment can fetch it.

## 5. Integrity / current check status

- Active project has 82 statically found `res://` references across scripts/scenes/config/resources; all 82 resolve to existing files.
- 21 GLB models are present in `assets/imported/`; additional menu/character/prop models remain in their own project folders.
- All 15 active WAV files are standard RIFF PCM (`comptype=NONE`), 16-bit, 44.1 kHz; the eight dialogue clips are mono.
- GDScript lexical scan: zero Pygments `Error` tokens in `brand_intro.gd`, `main_menu.gd`, and `opening.gd`. This is not an engine parser check.
- Main-menu script diff against the original base: only Start behavior and additional settings support changed; visual scene composition/art/font/background were not changed.
- **Not runtime-verified**: Godot 4.7.2 import/parse/scene launch, actual object alignment from camera, interaction feel, audio playback, pause/inventory behavior, and FPS. The build container does not have Godot or Blender installed.
