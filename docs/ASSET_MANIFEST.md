# Asset manifest – current clean project

| File / group | Role | Status |
|---|---|---|
| `assets/models/modular/Floor_Tile_Check.glb` | Original kit floor tile | Retained in asset library; not used in menu (replaced by custom dark wet-tile floor to avoid checkerboard) |
| `assets/models/modular/Wall_Plain.glb` | Corridor walls | Integrated by main-menu script; runtime placement pending verification |
| `assets/models/modular/Wall_Brick_Home.glb` | Corridor wall variation | Integrated by main-menu script; runtime placement pending verification |
| `assets/models/modular/Wall_Doorway.glb` | Door 13 opening | Integrated by main-menu script; runtime placement pending verification |
| `assets/models/modular/Wall_Window.glb` | Corridor window module | Integrated by main-menu script; runtime placement pending verification |
| `assets/models/low-poly_door.glb` | Door 13 | Integrated by main-menu script; runtime placement pending verification |
| `assets/models/elevator_-_low_poly_animated.glb` | Elevator | Retained in asset library for Chapter 1; not used in current menu view |
| `assets/models/lowpoly_notice_board.glb` | Notice board | Integrated by main-menu script; runtime placement pending verification |
| `assets/models/ceiling_fluorescent_light.glb` | Fluorescent fixtures | Integrated by main-menu script; runtime placement pending verification |
| `assets/models/security_cameras_low_polygon__game_ready.glb` | CCTV | Integrated by main-menu script; runtime placement pending verification |
| `assets/props/fire_extinguisher.glb` | Corridor safety prop | Integrated by main-menu script; runtime placement pending verification |
| `assets/audio/menu_rain.wav` | Menu rain ambience | Looped by menu script; source license still requires confirmation before public/commercial release |
| `assets/branding/canho13_title_lockup.png` | CĂN HỘ 13 title lockup | Displayed in the main menu, extracted from the user-approved title reference with a transparent background |
| `assets/branding/hit_creator_emblem_credits_only.jpg` | HIT creator emblem | Displayed only in Credits; not used as a menu background |
| `assets/branding/hit_profile.jpg` | Creator portrait | Integrated into Credits panel |
| `assets/fonts/BeVietnamPro-*.ttf` | UI font | Integrated by menu script |
| `assets/props/opening/smartphone-v1-lod0.glb` | Opening phone | Prepared for Stage 02, not yet placed in scene |
| `assets/props/opening/wallet.glb` | Opening wallet | Prepared for Stage 02, not yet placed in scene |
| `assets/props/opening/keyring.glb` | Opening keyring | Prepared for Stage 02, not yet placed in scene |
| `assets/audio/opening/*` | Opening ambience/SFX | Prepared for Stage 02, not yet used in scene |
| `assets/models/low_poly_simple_hallway_room.glb` | Previously supplied hallway shell | Included for later visual evaluation; not used in current composition |

## Menu revision additions (2026-12-06)

- `assets/models/plant_pot_large.glb`, `assets/models/plant_small.glb`: from Low Poly Modern Living Room Pack by reodesuxz; personal/commercial use and modification permitted; do not redistribute as standalone assets. License text is bundled at `assets/models/LOW_POLY_MODERN_LIVING_ROOM_LICENSE.txt`.
- `assets/audio/menu/menu_theme_prototype.wav`: original procedural ambient theme prototype generated for this project; HIT approval pending.
- `assets/audio/menu/dark_drone.ogg`, `fluorescent_rooms.ogg`: Horror Ambience & SFX Pack Free Sample; free for personal/commercial games/videos, not as a standalone sound pack.
- `assets/audio/menu/ui_click.ogg`, `ui_hover.ogg`: Retro Horror SFX Pack by Chris Lucas "oGnomo", CC0 1.0.
- `docs/menu_centered_visual_reference.png`: visual reference approved by HIT; not used as a rendered background or substitute for the 3D scene.

- `assets/models/plant_pot_large.glb`, `plant_small.glb`: used as corridor plants in the revised menu.
- `assets/audio/menu/menu_theme_prototype.wav`, `dark_drone.ogg`, `fluorescent_rooms.ogg`, `ui_click.ogg`, `ui_hover.ogg`: menu music/ambience and UI feedback layers.

## Opening asset status correction – HF04 I03

- `assets/props/opening/wallet.glb` and `keyring.glb`: instantiated as world pickups in the Hiếu apartment opening and then added to inventory.
- `assets/audio/opening/*`: several opening tracks are actively referenced by `scripts/opening.gd`, including ringtone, water drip, dragging slippers, three knocks, callback ringback, keyboard mix, and supplied nightmare howl/impact. Other files remain library assets; presence in the folder alone does not mean they are played.
- `assets/models/smoking/cigarette_low_poly.glb`: used for the loose cigarette on the windowsill, the cigarette held visual, and the smoking cinematic, with a simple cylinder fallback if import fails.
- `assets/models/smoking/vintage_lighter_1k.gltf`: world pickup and held lighter visual. The lighter flame is generated procedurally as a small emissive mesh and OmniLight; no dedicated lighter audio or hand animation is included.
- Smartphone: opening phone is generated procedurally by the opening script; do not list `smartphone-v1-lod0.glb` as integrated into the scene.
