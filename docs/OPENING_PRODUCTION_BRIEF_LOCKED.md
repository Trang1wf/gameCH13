# CĂN HỘ 13 – Production Brief (Opening Stage)

Status: DESIGN LOCKED / PRODUCTION AUTHORIZED BY USER
Scope: Opening sequence only. Later chapters are not part of this production pass.

## Production workflow
1. Audit resources for the current stage only.
2. Record each resource as: original received, staged, imported, placed, runtime-verified.
3. Identify genuinely missing resources and ask the user to provide them before implementation.
4. Present room plan, interactions, sequence, lighting and UI decisions for approval where not yet decided.
5. Build the opening only after the user has approved its design.
6. Runtime-test in Godot and deliver a ZIP. User tests and reports defects; iterate until accepted.
7. Start Chapter 1 only after the opening is accepted; repeat the same stage-gated workflow.

## Asset policy
- Apply all assets appropriate to the opening stage; do not ignore suitable resources already supplied.
- Do not force unrelated, duplicate or future-chapter assets into the opening room. Keep them catalogued and reserved for the correct stage, and explain every resource not used in the current stage.
- Never mark a resource integrated before it has been imported and placed; never mark a feature tested until it has run in Godot.
- Preserve originals and licenses. Do not overwrite source files.
- Keep the original HIT MASTER intro and main-menu presentation unchanged. The main menu may gain functionality only; do not change its font, layout, background, composition or branding.
- The in-game pause menu and settings UI may be redesigned professionally.

## Player and presentation decisions
- Primary gameplay is first-person.
- No character animation system, rigging or first-person hands are required for the opening. Do not add character animation as a dependency.
- On waking: phone ringtone is heard first; screen fades/defocuses, then sharpens into first-person view. Player sees the phone on the bedside table.
- Press E to pick up the phone. Display it as the held item in first-person without requiring visible hands. Keep it held during Trang's call and Hiếu's unanswered callback; only then stow it into the inventory.
- A cinematic static character showcase of Hiếu at the window is desired, prioritizing oblique/side and frontal angles. Verify the supplied static model pose before promising final shots; no rig/animation is to be added.
- Opening title card text: “HIẾU — 27 TUỔI” only, using polished typography and restrained cinematic treatment.

## Inventory and interactions
- TAB opens/closes personal inventory.
- Mouse wheel cycles/selects inventory items; left click selects/uses/inspects as context permits.
- Inventory actions include TAKE / STOW / INSPECT (Vietnamese labels in game: LẤY / CẤT / XEM).
- Each item has its own behavior and description, not a generic pickup-only action.
- ID card/document opens a readable inspection view with only approved character data.
- Key can be equipped/held; pressing E at its matching locked door attempts to unlock/open it.
- Maintain one authoritative item state: an item cannot remain in the world and also be duplicated in inventory/held view.
- E remains the environment interaction key; show clear target highlight and prompt.

## Narrative / duration
- Preserve the supplied source script and all dialogue word-for-word and in original order.
- No invented dialogue or canon events.
- It is acceptable for the opening to run slightly longer than the script if additional environmental storytelling and interactions improve pacing and lead into the core story. Do not pad with idle timers.
- Keep the established rain, water drip, dragging slippers, three knocks, call disconnect, unanswered callback, window and return-to-An Lạc sequence.

## Visual and technical quality
- Low-poly realistic art direction with believable real-world scale (Godot units: 1 unit = 1 metre), coherent layout, correct object orientation, collision, grounded placement and no mesh intersections.
- Dark rainy-night lighting with readable local light sources; avoid flat over-bright room lighting.
- All imported assets must be checked for mesh, materials, textures, scale, orientation, collision and visual quality in-game.
- No missing textures, broken/blue placeholder assets, floating/intersecting props or objects too small for first-person scale.
- Optimize draw calls, textures, lights/shadows, scripts, audio and UI. Measure FPS on the user's target PC; do not claim a frame-rate result without runtime measurement.
- Fix debugger errors at their source; do not suppress or hide them.
- Pause menu/settings must look complete and polished. Include graphics/display, brightness/gamma, mouse sensitivity, audio levels, language and FPS limit as appropriate.
- Main menu design is locked: functionality may be added, visual design must remain unchanged.

## Validation and acceptance
- Static checks are not runtime tests.
- Godot import, project parse, scene launch, audio playback, input, inventory, item interactions, pause/settings, transitions, collision and FPS must be checked in Godot.
- The user receives a ZIP only with a truthful validation report distinguishing passed, failed and not-yet-tested items.
- Opening is not accepted and Chapter 1 must not begin until the user confirms acceptance.

## Explicitly out of scope now
- Chapter 1 and later chapter environments and assets.
- Integrating every collected asset indiscriminately into the opening room.
- Reworking the main-menu visual design.
- Character rigging/mocap/animation.
