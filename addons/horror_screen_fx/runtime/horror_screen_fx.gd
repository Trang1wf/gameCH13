@tool
@icon("res://addons/horror_screen_fx/icons/horror_screen_fx.svg")
class_name HorrorScreenFX
extends CanvasLayer

signal intensity_changed(value: float)
signal preset_applied(preset: HorrorFXPreset)
signal preset_transition_started(preset: HorrorFXPreset, duration: float)
signal preset_transition_finished(preset: HorrorFXPreset)
signal fear_changed(value: float)
signal insanity_changed(value: float)
signal signal_loss_changed(value: float)
signal blackout_changed(value: float)
signal damage_triggered(strength: float)
signal quality_profile_changed(profile: int, profile_name: String)
signal effects_enabled_changed(enabled: bool)
signal event_started(event_name: StringName, event: HorrorFXEvent)
signal event_finished(event_name: StringName)
signal event_interrupted(event_name: StringName, replacement_event: StringName)
signal event_rejected(event_name: StringName, active_event: StringName)

enum QualityProfile {
	LOW,
	MEDIUM,
	HIGH,
}

const FX_SHADER := preload("res://addons/horror_screen_fx/shaders/horror_screen_fx.gdshader")
const INTERNAL_RECT_NAME := &"_HorrorScreenFXRect"
const QUALITY_PROFILE_NAMES := ["Low", "Medium", "High"]
const EDITION_NAME := "HorrorScreenFX Lite"
const BUILTIN_EVENT_PATHS := [
	"res://addons/horror_screen_fx/events/damage.tres",
	"res://addons/horror_screen_fx/events/jumpscare.tres",
]
const LITE_PRESET_PATHS := {
	&"subtle_dread": "res://addons/horror_screen_fx/presets/subtle_dread.tres",
	&"analog_intrusion": "res://addons/horror_screen_fx/presets/analog_intrusion.tres",
	&"blood_loss": "res://addons/horror_screen_fx/presets/blood_loss.tres",
}
const PRESET_PARAMETER_NAMES := [
	&"vignette_strength",
	&"vignette_softness",
	&"chromatic_aberration",
	&"distortion_strength",
	&"jitter_strength",
	&"breathing_strength",
	&"breathing_speed",
	&"radial_warp_strength",
	&"grain_strength",
	&"scanline_strength",
	&"scanline_density",
	&"flicker_strength",
	&"flicker_speed",
	&"glitch_strength",
	&"glitch_rate",
	&"glitch_blocks",
	&"tracking_strength",
	&"tracking_speed",
	&"tracking_width",
	&"dream_smear_strength",
	&"dream_smear_radius",
	&"contamination_strength",
	&"contamination_scale",
	&"contamination_speed",
	&"contamination_color",
	&"pulse_strength",
	&"pulse_speed",
	&"saturation",
	&"contrast",
	&"brightness",
	&"tint_color",
	&"tint_strength",
	&"edge_tint_color",
	&"edge_tint_strength",
]
const PULSE_PARAMETER_LIMITS := {
	&"chromatic_aberration": 0.04,
	&"distortion_strength": 0.08,
	&"jitter_strength": 0.08,
	&"grain_strength": 1.0,
	&"scanline_strength": 1.0,
	&"flicker_strength": 1.0,
	&"glitch_strength": 1.0,
	&"tracking_strength": 1.0,
	&"dream_smear_strength": 1.0,
	&"contamination_strength": 1.0,
	&"vignette_strength": 2.0,
	&"edge_tint_strength": 1.0,
}

@export_category("Horror Screen FX")
@export var effects_enabled: bool = true:
	set(value):
		effects_enabled = value
		_update_visibility()
		effects_enabled_changed.emit(effects_enabled)

@export_range(0.0, 1.0, 0.01) var intensity: float = 1.0:
	set(value):
		intensity = clampf(value, 0.0, 1.0)
		_refresh_master_intensity()
		intensity_changed.emit(intensity)

@export var preset: HorrorFXPreset:
	set(value):
		if value != null and not _is_supported_lite_preset(value):
			push_warning("HorrorScreenFX Lite supports Subtle Dread, Analog Intrusion and Blood Loss presets. Additional presets are included in the full edition.")
			return
		preset = value
		if preset != null:
			_apply_preset_to_material(preset)

@export_enum("Low", "Medium", "High") var quality_profile: int = QualityProfile.HIGH:
	set(value):
		quality_profile = clampi(value, QualityProfile.LOW, QualityProfile.HIGH)
		_set_shader_parameter(&"quality_level", quality_profile)
		quality_profile_changed.emit(quality_profile, get_quality_profile_name())

@export var preview_in_editor: bool = true:
	set(value):
		preview_in_editor = value
		_update_visibility()

var auto_register_builtin_events: bool = true
var allow_equal_priority_interrupts: bool = true

var fear_level: float = 0.0:
	set(value):
		fear_level = clampf(value, 0.0, 1.0)
		_set_shader_parameter(&"fear_level", fear_level)
		fear_changed.emit(fear_level)

var insanity_level: float = 0.0:
	set(value):
		insanity_level = clampf(value, 0.0, 1.0)
		_set_shader_parameter(&"insanity_level", insanity_level)
		insanity_changed.emit(insanity_level)

var signal_loss_level: float = 0.0:
	set(value):
		signal_loss_level = clampf(value, 0.0, 1.0)
		_set_shader_parameter(&"signal_loss_level", signal_loss_level)
		signal_loss_changed.emit(signal_loss_level)

var blackout_level: float = 0.0:
	set(value):
		blackout_level = clampf(value, 0.0, 1.0)
		_set_shader_parameter(&"blackout_level", blackout_level)
		blackout_changed.emit(blackout_level)

var damage_color: Color = Color(0.95, 0.025, 0.035)
var damage_exposure: float = 0.65
var blackout_color: Color = Color.BLACK

var _screen_rect: ColorRect
var _material: ShaderMaterial
var _intensity_tween: Tween
var _pulse_tween: Tween
var _damage_tween: Tween
var _preset_transition_tween: Tween
var _state_tweens: Dictionary = {}
var _parameter_pulse_tweens: Dictionary = {}
var _parameter_pulse_bases: Dictionary = {}
var _pulse_weight: float = 0.0
var _pulse_target: float = 1.0
var _damage_flash: float = 0.0:
	set(value):
		_damage_flash = clampf(value, 0.0, 1.0)
		_set_shader_parameter(&"damage_flash", _damage_flash)

var _transition_from_snapshot: Dictionary = {}
var _transition_to_snapshot: Dictionary = {}
var _event_library: Dictionary = {}
var _events_registered: bool = false
var _active_event: HorrorFXEvent
var _active_event_id: StringName = &""
var _event_serial: int = 0
var _event_previous_snapshot: Dictionary = {}
var _event_previous_runtime: Dictionary = {}
var _event_previous_preset: HorrorFXPreset
var _event_previous_intensity: float = 1.0


func _enter_tree() -> void:
	layer = 100
	_ensure_internal_nodes()
	_update_visibility()


func _ready() -> void:
	_ensure_internal_nodes()
	_refresh_master_intensity()
	_refresh_runtime_parameters()
	_set_shader_parameter(&"quality_level", quality_profile)
	if preset != null:
		_apply_preset_to_material(preset)
	_ensure_event_library()


func _exit_tree() -> void:
	_kill_tween(_intensity_tween)
	_kill_tween(_pulse_tween)
	_kill_tween(_damage_tween)
	_kill_tween(_preset_transition_tween)

	for tween_value in _state_tweens.values():
		_kill_tween(tween_value as Tween)
	_state_tweens.clear()

	for tween_value in _parameter_pulse_tweens.values():
		_kill_tween(tween_value as Tween)
	_parameter_pulse_tweens.clear()
	_parameter_pulse_bases.clear()


func set_effects_enabled(value: bool) -> void:
	effects_enabled = value


func is_effects_enabled() -> bool:
	return effects_enabled


func set_effect_intensity(value: float) -> void:
	intensity = value


func set_global_intensity(value: float) -> void:
	intensity = value


func set_quality_profile(profile_value: int) -> void:
	quality_profile = profile_value


func cycle_quality_profile() -> int:
	quality_profile = (quality_profile + 1) % QUALITY_PROFILE_NAMES.size()
	return quality_profile


func get_quality_profile_name(profile_value: int = -1) -> String:
	var resolved_profile := quality_profile if profile_value < 0 else profile_value
	resolved_profile = clampi(resolved_profile, QualityProfile.LOW, QualityProfile.HIGH)
	return QUALITY_PROFILE_NAMES[resolved_profile]


func apply_preset(new_preset: HorrorFXPreset, transition_duration: float = 0.0) -> void:
	if new_preset == null:
		push_warning("HorrorScreenFX Lite received a null preset.")
		return
	if not _is_supported_lite_preset(new_preset):
		push_warning("HorrorScreenFX Lite supports Subtle Dread, Analog Intrusion and Blood Loss presets. Additional presets are included in the full edition.")
		return
	if transition_duration > 0.0:
		_lite_feature_notice("smooth preset transitions")

	preset = new_preset
	preset_applied.emit(new_preset)


func transition_to_preset(
	preset_or_name: Variant, duration: float = 0.5, target_intensity: float = -1.0
) -> Tween:
	_lite_feature_notice("smooth preset transitions")
	return null

func transition_to_normal(duration: float = 0.5) -> Tween:
	_lite_feature_notice("smooth return transitions")
	return null

func transition_to_intensity(target: float, duration: float = 0.25) -> Tween:
	_lite_feature_notice("animated intensity transitions")
	return null

func animate_intensity(target: float, duration: float = 0.25) -> Tween:
	_lite_feature_notice("animated intensity transitions")
	return null


func _animate_intensity_internal(target: float, duration: float = 0.25) -> Tween:
	_kill_tween(_intensity_tween)

	_intensity_tween = create_tween()
	_intensity_tween.set_trans(Tween.TRANS_SINE)
	_intensity_tween.set_ease(Tween.EASE_IN_OUT)
	_intensity_tween.tween_property(
		self, "intensity", clampf(target, 0.0, 1.0), maxf(duration, 0.0)
	)
	return _intensity_tween


func pulse(target: float = 1.0, attack: float = 0.08, release: float = 0.35) -> Tween:
	_lite_feature_notice("temporary effect pulses")
	return null


func _pulse_internal(target: float = 1.0, attack: float = 0.08, release: float = 0.35) -> Tween:
	_kill_tween(_pulse_tween)

	_pulse_target = clampf(target, 0.0, 1.0)
	var start_weight := _pulse_weight

	_pulse_tween = create_tween()
	_pulse_tween.set_trans(Tween.TRANS_SINE)
	_pulse_tween.set_ease(Tween.EASE_IN_OUT)
	_pulse_tween.tween_method(_set_pulse_weight, start_weight, 1.0, maxf(attack, 0.0))
	_pulse_tween.tween_method(_set_pulse_weight, 1.0, 0.0, maxf(release, 0.0))
	_pulse_tween.tween_callback(_finish_pulse)
	return _pulse_tween


func pulse_effect(
	parameter_name: StringName, strength: float = 1.0, attack: float = 0.08, release: float = 0.35
) -> Tween:
	_lite_feature_notice("targeted effect pulses")
	return null

func glitch_burst(strength: float = 0.8, duration: float = 0.4) -> Tween:
	_lite_feature_notice("glitch burst helpers")
	return null

func cancel_pulse() -> void:
	_kill_tween(_pulse_tween)
	_pulse_tween = null
	_set_pulse_weight(0.0)


func cancel_parameter_pulses() -> void:
	for parameter_name in _parameter_pulse_tweens.keys():
		var tween: Tween = _parameter_pulse_tweens.get(parameter_name) as Tween
		_kill_tween(tween)
		if _parameter_pulse_bases.has(parameter_name):
			_set_shader_parameter(parameter_name, _parameter_pulse_bases[parameter_name])
	_parameter_pulse_tweens.clear()
	_parameter_pulse_bases.clear()


func trigger_damage(
	strength: float = 1.0, attack: float = 0.025, hold: float = 0.04, release: float = 0.45
) -> Tween:
	_lite_feature_notice("standalone damage helpers; use the Damage event in Lite")
	return null


func _trigger_damage_internal(
	strength: float = 1.0, attack: float = 0.025, hold: float = 0.04, release: float = 0.45
) -> Tween:
	_kill_tween(_damage_tween)

	var target_strength := clampf(strength, 0.0, 1.0)
	damage_triggered.emit(target_strength)

	_damage_tween = create_tween()
	_damage_tween.set_trans(Tween.TRANS_SINE)
	_damage_tween.set_ease(Tween.EASE_OUT)
	_damage_tween.tween_property(self, "_damage_flash", target_strength, maxf(attack, 0.0))
	if hold > 0.0:
		_damage_tween.tween_interval(hold)
	_damage_tween.set_ease(Tween.EASE_IN_OUT)
	_damage_tween.tween_property(self, "_damage_flash", 0.0, maxf(release, 0.0))
	_damage_tween.tween_callback(_finish_damage)
	return _damage_tween


func cancel_damage() -> void:
	_kill_tween(_damage_tween)
	_damage_tween = null
	_damage_flash = 0.0


func set_fear(value: float, duration: float = 0.25) -> Tween:
	_lite_feature_notice("fear state controls")
	return null

func set_insanity(value: float, duration: float = 0.25) -> Tween:
	_lite_feature_notice("insanity state controls")
	return null

func set_sanity(value: float, duration: float = 0.25) -> Tween:
	_lite_feature_notice("sanity state controls")
	return null

func set_signal_loss(value: float, duration: float = 0.25) -> Tween:
	_lite_feature_notice("signal-loss state controls")
	return null

func set_blackout(value: float, duration: float = 0.25) -> Tween:
	_lite_feature_notice("blackout state controls")
	return null

func fade_to_black(duration: float = 0.5) -> Tween:
	_lite_feature_notice("blackout transitions")
	return null

func fade_from_black(duration: float = 0.5) -> Tween:
	_lite_feature_notice("blackout transitions")
	return null

func reset_runtime_states(duration: float = 0.25) -> void:
	_lite_feature_notice("runtime state controls")

func register_event(event: HorrorFXEvent, replace_existing: bool = true) -> bool:
	_lite_feature_notice("custom reactive events")
	return false


func _register_event_internal(event: HorrorFXEvent, replace_existing: bool = true) -> bool:
	if event == null:
		push_warning("HorrorScreenFX.register_event received a null resource.")
		return false

	var normalized_id := event.normalized_id()
	if String(normalized_id).is_empty():
		push_warning("HorrorScreenFX event IDs cannot be empty.")
		return false
	if _event_library.has(normalized_id) and not replace_existing:
		return false

	_event_library[normalized_id] = event
	return true


func unregister_event(event_name: StringName) -> bool:
	_lite_feature_notice("custom reactive events")
	return false

func has_event(event_name: StringName) -> bool:
	_ensure_event_library()
	return _event_library.has(_normalize_event_id(event_name))


func get_event(event_name: StringName) -> HorrorFXEvent:
	_ensure_event_library()
	return _event_library.get(_normalize_event_id(event_name)) as HorrorFXEvent


func get_event_names() -> Array[StringName]:
	_ensure_event_library()
	var names: Array[StringName] = []
	for event_name in _event_library.keys():
		names.append(StringName(event_name))
	names.sort()
	return names


func get_event_display_name(event_name: StringName) -> String:
	var event := get_event(event_name)
	if event == null:
		return String(event_name)
	return event.display_name


func get_active_event_name() -> StringName:
	return _active_event_id


func is_event_active(event_name: StringName = &"") -> bool:
	if _active_event == null:
		return false
	if String(event_name).is_empty():
		return true
	return _active_event_id == _normalize_event_id(event_name)


func play_event(event_name: StringName, strength: float = 1.0, options: Dictionary = {}) -> bool:
	_ensure_event_library()
	var normalized_id := _normalize_event_id(event_name)
	var event := _event_library.get(normalized_id) as HorrorFXEvent
	if event == null:
		push_warning("HorrorScreenFX.play_event could not find event '%s'." % String(event_name))
		return false

	var force := bool(options.get("force", false))
	if _active_event != null and not force:
		var lower_priority := event.priority < _active_event.priority
		var equal_blocked := (
			event.priority == _active_event.priority and not allow_equal_priority_interrupts
		)
		if lower_priority or equal_blocked:
			event_rejected.emit(normalized_id, _active_event_id)
			return false

	var previous_active_id := _active_event_id
	var replacing_active := _active_event != null
	if replacing_active:
		event_interrupted.emit(previous_active_id, normalized_id)
	else:
		_event_previous_snapshot = _capture_material_snapshot()
		_event_previous_runtime = _capture_runtime_snapshot()
		_event_previous_preset = preset
		_event_previous_intensity = intensity

	_event_serial += 1
	var serial := _event_serial
	_active_event = event
	_active_event_id = normalized_id
	cancel_pulse()
	cancel_parameter_pulses()
	cancel_damage()

	var scaled_strength := clampf(strength, 0.0, 1.0)
	var attack := float(options.get("attack", event.attack))
	var hold := float(options.get("hold", event.hold))
	var release := float(options.get("release", event.release))
	var should_restore := bool(options.get("return_to_previous", event.return_to_previous))
	var event_intensity := float(options.get("intensity", event.target_intensity))
	var requested_intensity := lerpf(intensity, event_intensity, scaled_strength)
	requested_intensity = clampf(requested_intensity, 0.0, 1.0)

	if event.preset != null:
		var event_snapshot := _blend_snapshots(
			_capture_material_snapshot(), _snapshot_from_preset(event.preset), scaled_strength
		)
		_start_snapshot_transition(event_snapshot, attack, null, false)
	_animate_intensity_internal(requested_intensity, attack)
	_apply_event_runtime_targets(event, scaled_strength, attack)

	var scaled_pulse := clampf(event.pulse_strength * scaled_strength, 0.0, 1.0)
	if scaled_pulse > 0.001:
		_pulse_internal(lerpf(intensity, 1.0, scaled_pulse), event.pulse_attack, event.pulse_release)
	var scaled_damage := clampf(event.damage_strength * scaled_strength, 0.0, 1.0)
	if scaled_damage > 0.001:
		_trigger_damage_internal(scaled_damage, event.damage_attack, event.damage_hold, event.damage_release)

	event_started.emit(normalized_id, event)
	if hold >= 0.0:
		_run_event_lifecycle(
			serial, normalized_id, maxf(attack, 0.0) + hold, release, should_restore
		)
	return true


func stop_event(
	event_name: StringName = &"", duration: float = -1.0, restore_previous: bool = true
) -> bool:
	if _active_event == null:
		return false
	if not String(event_name).is_empty() and _normalize_event_id(event_name) != _active_event_id:
		return false

	var finished_id := _active_event_id
	var release_duration := _active_event.release if duration < 0.0 else maxf(duration, 0.0)
	_event_serial += 1
	var serial := _event_serial
	_active_event = null
	_active_event_id = &""
	cancel_pulse()
	cancel_parameter_pulses()
	cancel_damage()

	if restore_previous and not _event_previous_snapshot.is_empty():
		_start_snapshot_transition(_event_previous_snapshot, release_duration, null, false)
		_animate_intensity_internal(_event_previous_intensity, release_duration)
		_restore_runtime_snapshot(_event_previous_runtime, release_duration)

	_finish_event_lifecycle(serial, finished_id, release_duration)
	return true


func cancel_event(event_name: StringName = &"") -> bool:
	return stop_event(event_name, 0.0, true)


func set_parameter(parameter_name: StringName, value: Variant) -> void:
	_lite_feature_notice("direct shader parameter editing")

func get_parameter(parameter_name: StringName) -> Variant:
	_lite_feature_notice("direct shader parameter editing")
	return null

func _run_event_lifecycle(
	serial: int,
	event_name: StringName,
	active_duration: float,
	release_duration: float,
	should_restore: bool
) -> void:
	if active_duration > 0.0:
		await get_tree().create_timer(active_duration, false).timeout
	if serial != _event_serial or _active_event_id != event_name:
		return
	stop_event(event_name, release_duration, should_restore)


func _finish_event_lifecycle(serial: int, event_name: StringName, duration: float) -> void:
	if duration > 0.0:
		await get_tree().create_timer(duration, false).timeout
	if serial != _event_serial:
		return
	event_finished.emit(event_name)
	_clear_event_restore_state()


func _apply_event_runtime_targets(event: HorrorFXEvent, strength: float, duration: float) -> void:
	_animate_state(&"fear_level", lerpf(fear_level, event.fear, strength), duration)
	_animate_state(&"insanity_level", lerpf(insanity_level, event.insanity, strength), duration)
	_animate_state(&"signal_loss_level", lerpf(signal_loss_level, event.signal_loss, strength), duration)
	_animate_state(&"blackout_level", lerpf(blackout_level, event.blackout, strength), duration)


func _ensure_event_library() -> void:
	if _events_registered:
		return
	_events_registered = true

	if auto_register_builtin_events:
		for event_path in BUILTIN_EVENT_PATHS:
			var loaded_event := load(event_path) as HorrorFXEvent
			if loaded_event != null:
				_register_event_internal(loaded_event)



func _normalize_event_id(event_name: StringName) -> StringName:
	var normalized := String(event_name).strip_edges().to_lower()
	normalized = normalized.replace(" ", "_").replace("-", "_")
	return StringName(normalized)


func _clear_event_restore_state() -> void:
	_event_previous_snapshot.clear()
	_event_previous_runtime.clear()
	_event_previous_preset = null
	_event_previous_intensity = intensity


func _capture_runtime_snapshot() -> Dictionary:
	return {
		"fear": fear_level,
		"insanity": insanity_level,
		"signal_loss": signal_loss_level,
		"blackout": blackout_level,
	}


func _restore_runtime_snapshot(snapshot: Dictionary, duration: float) -> void:
	_animate_state(&"fear_level", float(snapshot.get("fear", 0.0)), duration)
	_animate_state(&"insanity_level", float(snapshot.get("insanity", 0.0)), duration)
	_animate_state(&"signal_loss_level", float(snapshot.get("signal_loss", 0.0)), duration)
	_animate_state(&"blackout_level", float(snapshot.get("blackout", 0.0)), duration)


func _animate_state(property_name: StringName, target: float, duration: float) -> Tween:
	var previous_tween: Tween = _state_tweens.get(property_name) as Tween
	_kill_tween(previous_tween)

	var tween := create_tween()
	tween.set_trans(Tween.TRANS_SINE)
	tween.set_ease(Tween.EASE_IN_OUT)
	tween.tween_property(self, String(property_name), clampf(target, 0.0, 1.0), maxf(duration, 0.0))
	tween.finished.connect(_clear_state_tween.bind(property_name, tween))
	_state_tweens[property_name] = tween
	return tween


func _clear_state_tween(property_name: StringName, finished_tween: Tween) -> void:
	if _state_tweens.get(property_name) == finished_tween:
		_state_tweens.erase(property_name)


func _set_pulse_weight(value: float) -> void:
	_pulse_weight = clampf(value, 0.0, 1.0)
	_refresh_master_intensity()


func _finish_pulse() -> void:
	_pulse_weight = 0.0
	_pulse_tween = null
	_refresh_master_intensity()


func _set_pulsed_parameter(value: float, parameter_name: StringName) -> void:
	_set_shader_parameter(parameter_name, value)


func _finish_parameter_pulse(parameter_name: StringName, finished_tween: Tween) -> void:
	if _parameter_pulse_tweens.get(parameter_name) != finished_tween:
		return
	if _parameter_pulse_bases.has(parameter_name):
		_set_shader_parameter(parameter_name, _parameter_pulse_bases[parameter_name])
	_parameter_pulse_tweens.erase(parameter_name)
	_parameter_pulse_bases.erase(parameter_name)


func _finish_damage() -> void:
	_damage_flash = 0.0
	_damage_tween = null


func _refresh_master_intensity() -> void:
	var effective_intensity := lerpf(intensity, _pulse_target, _pulse_weight)
	_set_shader_parameter(&"master_intensity", clampf(effective_intensity, 0.0, 1.0))


func _refresh_runtime_parameters() -> void:
	_set_shader_parameter(&"fear_level", fear_level)
	_set_shader_parameter(&"insanity_level", insanity_level)
	_set_shader_parameter(&"signal_loss_level", signal_loss_level)
	_set_shader_parameter(&"blackout_level", blackout_level)
	_set_shader_parameter(&"damage_flash", _damage_flash)
	_set_shader_parameter(&"damage_color", damage_color)
	_set_shader_parameter(&"damage_exposure", damage_exposure)
	_set_shader_parameter(&"blackout_color", blackout_color)
	_set_shader_parameter(&"quality_level", quality_profile)


func _ensure_internal_nodes() -> void:
	if is_instance_valid(_screen_rect) and is_instance_valid(_material):
		return

	var existing := get_node_or_null(NodePath(String(INTERNAL_RECT_NAME))) as ColorRect
	if existing != null:
		_screen_rect = existing
		_material = _screen_rect.material as ShaderMaterial
		if _material == null:
			_material = _create_material()
			_screen_rect.material = _material
		return

	_screen_rect = ColorRect.new()
	_screen_rect.name = INTERNAL_RECT_NAME
	_screen_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_screen_rect.color = Color.WHITE
	_screen_rect.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_material = _create_material()
	_screen_rect.material = _material
	add_child(_screen_rect, false, Node.INTERNAL_MODE_BACK)


func _create_material() -> ShaderMaterial:
	var shader_material := ShaderMaterial.new()
	shader_material.shader = FX_SHADER
	shader_material.resource_local_to_scene = true
	return shader_material


func _update_visibility() -> void:
	_ensure_internal_nodes()
	if _screen_rect == null:
		return
	_screen_rect.visible = effects_enabled and (preview_in_editor or not Engine.is_editor_hint())


func _apply_preset_to_material(value: HorrorFXPreset) -> void:
	_apply_snapshot(_snapshot_from_preset(value))
	_refresh_master_intensity()
	_refresh_runtime_parameters()


func _snapshot_from_preset(value: HorrorFXPreset) -> Dictionary:
	var snapshot: Dictionary = {}
	if value == null:
		return snapshot
	for parameter_name in PRESET_PARAMETER_NAMES:
		snapshot[parameter_name] = value.get(parameter_name)
	return snapshot


func _capture_material_snapshot() -> Dictionary:
	_ensure_internal_nodes()
	var snapshot: Dictionary = {}
	for parameter_name in PRESET_PARAMETER_NAMES:
		snapshot[parameter_name] = _get_shader_parameter_internal(parameter_name)
	return snapshot


func _blend_snapshots(
	from_snapshot: Dictionary, to_snapshot: Dictionary, weight: float
) -> Dictionary:
	var blended: Dictionary = {}
	var t := clampf(weight, 0.0, 1.0)
	for parameter_name in PRESET_PARAMETER_NAMES:
		var from_value: Variant = from_snapshot.get(parameter_name)
		var to_value: Variant = to_snapshot.get(parameter_name, from_value)
		if from_value is Color and to_value is Color:
			blended[parameter_name] = (from_value as Color).lerp(to_value as Color, t)
		elif (from_value is float or from_value is int) and (to_value is float or to_value is int):
			blended[parameter_name] = lerpf(float(from_value), float(to_value), t)
		else:
			blended[parameter_name] = to_value if t >= 1.0 else from_value
	return blended


func _apply_snapshot(snapshot: Dictionary) -> void:
	for parameter_name in PRESET_PARAMETER_NAMES:
		if snapshot.has(parameter_name):
			_set_shader_parameter(parameter_name, snapshot[parameter_name])


func _start_snapshot_transition(
	target_snapshot: Dictionary, duration: float, target_preset: HorrorFXPreset, emit_signals: bool
) -> Tween:
	_kill_tween(_preset_transition_tween)
	_transition_from_snapshot = _capture_material_snapshot()
	_transition_to_snapshot = target_snapshot.duplicate(true)
	var safe_duration := maxf(duration, 0.0)

	if emit_signals and target_preset != null:
		preset_transition_started.emit(target_preset, safe_duration)

	if safe_duration <= 0.0:
		_transition_to_snapshot = target_snapshot.duplicate(true)
		_complete_snapshot_transition(target_preset, emit_signals)
		return null

	_preset_transition_tween = create_tween()
	_preset_transition_tween.set_trans(Tween.TRANS_SINE)
	_preset_transition_tween.set_ease(Tween.EASE_IN_OUT)
	_preset_transition_tween.tween_method(_set_transition_weight, 0.0, 1.0, safe_duration)
	_preset_transition_tween.tween_callback(
		_complete_snapshot_transition.bind(target_preset, emit_signals)
	)
	return _preset_transition_tween


func _set_transition_weight(weight: float) -> void:
	var t := clampf(weight, 0.0, 1.0)
	for parameter_name in PRESET_PARAMETER_NAMES:
		if not _transition_from_snapshot.has(parameter_name):
			continue
		if not _transition_to_snapshot.has(parameter_name):
			continue
		var from_value: Variant = _transition_from_snapshot[parameter_name]
		var to_value: Variant = _transition_to_snapshot[parameter_name]
		if from_value is Color and to_value is Color:
			_set_shader_parameter(parameter_name, (from_value as Color).lerp(to_value as Color, t))
		elif (from_value is float or from_value is int) and (to_value is float or to_value is int):
			_set_shader_parameter(parameter_name, lerpf(float(from_value), float(to_value), t))
		else:
			_set_shader_parameter(parameter_name, to_value if t >= 1.0 else from_value)


func _complete_snapshot_transition(target_preset: HorrorFXPreset, emit_signals: bool) -> void:
	_apply_snapshot(_transition_to_snapshot)
	_transition_from_snapshot.clear()
	_transition_to_snapshot.clear()
	_preset_transition_tween = null
	if target_preset != null:
		preset = target_preset
		if emit_signals:
			preset_applied.emit(target_preset)
			preset_transition_finished.emit(target_preset)


func _resolve_preset(preset_or_name: Variant) -> HorrorFXPreset:
	if preset_or_name is HorrorFXPreset:
		var resource := preset_or_name as HorrorFXPreset
		return resource if _is_supported_lite_preset(resource) else null

	if preset_or_name is String or preset_or_name is StringName:
		var key := String(preset_or_name).strip_edges().to_lower()
		key = key.replace(" ", "_").replace("-", "_")
		var path := String(LITE_PRESET_PATHS.get(StringName(key), ""))
		if not path.is_empty() and ResourceLoader.exists(path):
			return load(path) as HorrorFXPreset

	return null


func _is_supported_lite_preset(value: HorrorFXPreset) -> bool:
	if value == null:
		return false
	return LITE_PRESET_PATHS.values().has(value.resource_path)


func _get_shader_parameter_internal(parameter_name: StringName) -> Variant:
	_ensure_internal_nodes()
	if _material == null:
		return null
	return _material.get_shader_parameter(parameter_name)


func _lite_feature_notice(feature_name: String) -> void:
	push_warning("%s is not included in HorrorScreenFX Lite. Upgrade to the full edition for %s." % [feature_name.capitalize(), feature_name])


func _set_shader_parameter(parameter_name: StringName, value: Variant) -> void:
	_ensure_internal_nodes()
	if _material != null:
		_material.set_shader_parameter(parameter_name, value)


func _kill_tween(tween: Tween) -> void:
	if is_instance_valid(tween):
		tween.kill()
