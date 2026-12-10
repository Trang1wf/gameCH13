extends Node

## Shared state for the opening and later chapters.
## Stamina remains on the player controller; this singleton handles mental state,
## short-term panic and the limited cigarette supply.

signal mental_changed(value: float, maximum: float)
signal panic_changed(value: float, maximum: float)
signal cigarettes_changed(value: int)
signal state_changed

const MAX_MENTAL: float = 100.0
const MAX_PANIC: float = 100.0
const STARTING_CIGARETTES: int = 10
const CIGARETTE_MENTAL_RECOVERY: float = 15.0

var mental: float = MAX_MENTAL
var panic: float = 0.0
var cigarettes: int = STARTING_CIGARETTES
var panic_decay_per_second: float = 1.5


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_PAUSABLE
	_emit_state()


func _process(delta: float) -> void:
	if panic > 0.0:
		panic = maxf(0.0, panic - panic_decay_per_second * delta)
		panic_changed.emit(panic, MAX_PANIC)


func reset_run() -> void:
	mental = MAX_MENTAL
	panic = 0.0
	cigarettes = STARTING_CIGARETTES
	_emit_state()


func apply_stress(mental_delta: float = 0.0, panic_delta: float = 0.0) -> void:
	mental = clampf(mental + mental_delta, 0.0, MAX_MENTAL)
	panic = clampf(panic + panic_delta, 0.0, MAX_PANIC)
	_emit_state()


func recover_mental(amount: float) -> void:
	mental = clampf(mental + maxf(0.0, amount), 0.0, MAX_MENTAL)
	mental_changed.emit(mental, MAX_MENTAL)
	state_changed.emit()


func use_cigarette(is_safe_area: bool = true) -> bool:
	if not is_safe_area:
		return false
	if cigarettes <= 0:
		return false
	cigarettes -= 1
	mental = clampf(mental + CIGARETTE_MENTAL_RECOVERY, 0.0, MAX_MENTAL)
	panic = maxf(0.0, panic - 8.0)
	_emit_state()
	return true


func add_cigarettes(amount: int) -> void:
	if amount <= 0:
		return
	cigarettes += amount
	cigarettes_changed.emit(cigarettes)
	state_changed.emit()


func _emit_state() -> void:
	mental_changed.emit(mental, MAX_MENTAL)
	panic_changed.emit(panic, MAX_PANIC)
	cigarettes_changed.emit(cigarettes)
	state_changed.emit()
