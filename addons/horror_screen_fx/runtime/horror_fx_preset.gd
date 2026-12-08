@tool
class_name HorrorFXPreset
extends Resource

@export_category("Identity")
@export var display_name: String = "Untitled Preset"
@export_multiline var description: String = ""

@export_category("Lens")
@export_range(0.0, 2.0, 0.01) var vignette_strength: float = 0.45
@export_range(0.01, 1.0, 0.01) var vignette_softness: float = 0.45
@export_range(0.0, 0.04, 0.0001) var chromatic_aberration: float = 0.002
@export_range(0.0, 0.08, 0.0001) var distortion_strength: float = 0.002
@export_range(0.0, 0.08, 0.0001) var jitter_strength: float = 0.001
@export_range(0.0, 0.12, 0.0001) var breathing_strength: float = 0.0
@export_range(0.0, 12.0, 0.05) var breathing_speed: float = 1.0
@export_range(-0.15, 0.15, 0.0001) var radial_warp_strength: float = 0.0

@export_category("Analog Corruption")
@export_range(0.0, 1.0, 0.01) var grain_strength: float = 0.08
@export_range(0.0, 1.0, 0.01) var scanline_strength: float = 0.08
@export_range(40.0, 1200.0, 1.0) var scanline_density: float = 360.0
@export_range(0.0, 1.0, 0.01) var flicker_strength: float = 0.0
@export_range(0.0, 30.0, 0.1) var flicker_speed: float = 12.0
@export_range(0.0, 1.0, 0.01) var glitch_strength: float = 0.0
@export_range(0.0, 30.0, 0.1) var glitch_rate: float = 8.0
@export_range(4.0, 100.0, 1.0) var glitch_blocks: float = 28.0
@export_range(0.0, 1.0, 0.01) var tracking_strength: float = 0.0
@export_range(-3.0, 3.0, 0.01) var tracking_speed: float = 0.35
@export_range(0.005, 0.35, 0.005) var tracking_width: float = 0.08

@export_category("Dream & Contamination")
@export_range(0.0, 1.0, 0.01) var dream_smear_strength: float = 0.0
@export_range(0.0, 0.04, 0.0005) var dream_smear_radius: float = 0.008
@export_range(0.0, 1.0, 0.01) var contamination_strength: float = 0.0
@export_range(1.0, 24.0, 0.1) var contamination_scale: float = 7.0
@export_range(-3.0, 3.0, 0.01) var contamination_speed: float = 0.15
@export_color_no_alpha var contamination_color: Color = Color(0.28, 0.015, 0.025)

@export_category("Mood")
@export_range(0.0, 1.0, 0.01) var pulse_strength: float = 0.0
@export_range(0.0, 16.0, 0.05) var pulse_speed: float = 1.5
@export_range(0.0, 2.0, 0.01) var saturation: float = 0.85
@export_range(0.25, 2.5, 0.01) var contrast: float = 1.05
@export_range(-0.5, 0.5, 0.01) var brightness: float = 0.0
@export_color_no_alpha var tint_color: Color = Color(0.78, 0.88, 1.0)
@export_range(0.0, 1.0, 0.01) var tint_strength: float = 0.06
@export_color_no_alpha var edge_tint_color: Color = Color(0.8, 0.05, 0.08)
@export_range(0.0, 1.0, 0.01) var edge_tint_strength: float = 0.0
