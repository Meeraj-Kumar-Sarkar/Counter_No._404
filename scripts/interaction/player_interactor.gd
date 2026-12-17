class_name PlayerInteractor
extends RayCast3D

signal prompt_changed(prompt: String)

@export_range(0.5, 4.0, 0.1) var reach: float = 2.4

var _available: bool = true
var _prompt: String = ""


func _ready() -> void:
	target_position = Vector3.FORWARD * reach
	collision_mask = 5 # Architecture and targets share the same line-of-sight test.
	collide_with_areas = true
	collide_with_bodies = true
	hit_from_inside = true


func set_available(available: bool) -> void:
	_available = available
	if not available:
		_set_prompt("")


func _physics_process(_delta: float) -> void:
	var target := _current_target()
	_set_prompt(target.get_prompt() if target != null else "")


func _unhandled_input(event: InputEvent) -> void:
	if not _available or not event.is_action_pressed("interact"):
		return

	# Recheck on the actual key press; the last physics tick can predate a turn.
	force_raycast_update()
	var target := _current_target()
	if target != null:
		get_viewport().set_input_as_handled()
		target.interact()


func _current_target() -> InteractionTarget:
	if not _available:
		return null
	return get_collider() as InteractionTarget


func _set_prompt(prompt: String) -> void:
	if prompt != _prompt:
		_prompt = prompt
		prompt_changed.emit(prompt)
