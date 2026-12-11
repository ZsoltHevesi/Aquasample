extends XRToolsPickable

@export var species_id: StringName
var place: StringName = &"tank"      # tank, tray, shelf
var home := Vector3.INF              # tray slot for auto-return
var move_tween: Tween
var _wriggle_t := 0.0

func _ready() -> void:
	add_to_group("critter")
	picked_up.connect(func(): if move_tween: move_tween.kill())
	var ap := find_child("AnimationPlayer", true, false) as AnimationPlayer

func _physics_process(delta: float) -> void:
	if is_picked_up() or freeze:
		return
	_wriggle_t -= delta
	if _wriggle_t <= 0.0:
		_wriggle_t = randf_range(0.7, 1.6)
		apply_central_impulse(Vector3(randf_range(-1, 1), 0.6, randf_range(-1, 1)) * mass * 0.25)
		apply_torque_impulse(Vector3.UP * randf_range(-1, 1) * mass * 0.02)
