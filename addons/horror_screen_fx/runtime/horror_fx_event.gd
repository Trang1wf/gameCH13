@tool
class_name HorrorFXEvent
extends Resource

## Gameplay reaction resource used by the built-in Lite events.
## Creating and registering custom events is supported by the full edition.

@export_category("Identity")
@export var event_id: StringName = &"custom_event"
@export var display_name: String = "Custom Event"
@export_multiline var description: String = ""
@export_range(0, 100, 1) var priority: int = 10

@export_category("Visual Target")
@export var preset: HorrorFXPreset
@export_range(0.0, 1.0, 0.01) var target_intensity: float = 1.0

@export_category("Timing")
@export_range(0.0, 10.0, 0.01) var attack: float = 0.12
@export_range(-1.0, 30.0, 0.05) var hold: float = 0.65
@export_range(0.0, 10.0, 0.01) var release: float = 0.45
@export var return_to_previous: bool = true

@export_category("Runtime Layers")
@export_range(0.0, 1.0, 0.01) var fear: float = 0.0
@export_range(0.0, 1.0, 0.01) var insanity: float = 0.0
@export_range(0.0, 1.0, 0.01) var signal_loss: float = 0.0
@export_range(0.0, 1.0, 0.01) var blackout: float = 0.0

@export_category("Transient Reactions")
@export_range(0.0, 1.0, 0.01) var pulse_strength: float = 0.0
@export_range(0.0, 3.0, 0.01) var pulse_attack: float = 0.06
@export_range(0.0, 5.0, 0.01) var pulse_release: float = 0.45
@export_range(0.0, 1.0, 0.01) var damage_strength: float = 0.0
@export_range(0.0, 1.0, 0.01) var damage_attack: float = 0.02
@export_range(0.0, 2.0, 0.01) var damage_hold: float = 0.04
@export_range(0.0, 5.0, 0.01) var damage_release: float = 0.5


func normalized_id() -> StringName:
	var normalized := String(event_id).strip_edges().to_lower()
	normalized = normalized.replace(" ", "_").replace("-", "_")
	return StringName(normalized)
