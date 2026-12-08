# Menu revision – 06/12/2026

## Direction approved by HIT

- Keep the actual 3D low-poly corridor made from the supplied game assets; do not use a separate photorealistic illustration as the game background.
- Center the title and menu stack, based on the approved visual reference.
- Use muted concrete, aged wood, dark wet tile, warm fluorescent light and cool rainy exterior colors.
- Remove the high-contrast black/white checker floor.
- Darken wall materials by tinting their original materials instead of replacing their textures.
- Add a restrained transparent menu panel and custom dark/red button states.
- Use subtle 3D fluorescent flicker, a distant rainy view and low-poly building silhouettes.
- Use the cropped transparent title lockup from the approved title reference for the menu header so the title lettering matches the approved composition.
- Keep the square HIT creator emblem out of the menu background/header; show it only inside the Credits panel with aspect-preserving display.
- Do not stretch or crop the square creator emblem across the screen.

## Menu audio layers

- `menu_theme_prototype.wav`: original procedural dark ambient musical bed generated for this project; it is a prototype, not the final score.
- `dark_drone.ogg`: low-level background atmosphere.
- `fluorescent_rooms.ogg`: very quiet electrical/room ambience.
- `menu_rain.wav`: rain layer (license verification still pending because the original source license text was not included).
- `ui_click.ogg` and `ui_hover.ogg`: UI sounds from the CC0 Lo-Fi Horror SFX Pack.

Separate sliders are provided for master volume, music, ambience and rain.

## Runtime caveat

This workspace does not contain Godot 4.x. The revised GDScript and project file have been checked statically and packaged, but the new lighting, model orientation, particle rain, audio loop and responsive layout must still be confirmed by running the project in Godot on the Windows machine.


## Title/logo correction (revision 03)

- Removed the separate `HIT brand` square image from the main menu header. It is no longer used as a menu background or large decorative overlay.
- Replaced generic `CĂN HỘ`, `13`, and subtitle labels with `assets/branding/canho13_title_lockup.png`, a transparent title lockup derived from the approved title-screen reference so the distressed lettering, red `13`, monogram, and `HIT PRESENTS` match the supplied visual direction.
- Renamed the square creator emblem asset to `hit_creator_emblem_credits_only.jpg` and restricted its usage to the Credits panel. The Credits image uses `KEEP_ASPECT_CENTERED`, not `KEEP_ASPECT_COVERED`.
- Re-centered the menu panel beneath the title lockup.
- This revision addresses the screenshot issue where the square HIT emblem appeared as a large cropped image on the right and the menu title had been rebuilt using generic text labels.
