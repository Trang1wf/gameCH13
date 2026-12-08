# C13_HF04_I23 — collision follow-up

Follow-up to I22:
- Disabled the standing CharacterBody capsule during the scripted seated opening pose so Hiếu can be placed at the chair center without the physics capsule pushing him away.
- Kept the capsule disabled during the scripted lying-down sleep pose so the bed collision cannot eject the player.
- Re-enabled the capsule after waking at the bedside phone position, before player movement is restored.

Static source assertions and ZIP CRC were checked. Godot runtime still needs in-engine verification.
