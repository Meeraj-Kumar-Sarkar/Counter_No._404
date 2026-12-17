class_name FirstPersonPlayer
extends CharacterBody3D

@export_range(0.03, 0.35, 0.01) var mouse_sensitivity: float = 0.12
@export var walk_speed: float = 2.6
@export var sprint_speed: float = 4.1
@export var acceleration: float = 15.0
@export var deceleration: float = 20.0

@onready var view_camera: Camera3D = $Eyes/Camera3D
@onready var interactor: PlayerInteractor = $Eyes/Camera3D/InteractionRay
@onready var _eyes: Node3D = $Eyes

var controls_enabled: bool = true


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func set_controls_enabled(enabled: bool) -> void:
	controls_enabled = enabled
	interactor.set_available(enabled)
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED if enabled else Input.MOUSE_MODE_VISIBLE
	if not enabled:
		velocity.x = 0.0
		velocity.z = 0.0


func _unhandled_input(event: InputEvent) -> void:
	if controls_enabled and event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		var motion: Vector2 = event.screen_relative * deg_to_rad(mouse_sensitivity)
		rotate_y(-motion.x)
		_eyes.rotation.x = clampf(_eyes.rotation.x - motion.y, deg_to_rad(-85), deg_to_rad(85))


func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	var input_direction := Vector2.ZERO
	if controls_enabled:
		input_direction = Input.get_vector("move_left", "move_right", "move_forward", "move_backward")

	var direction := basis * Vector3(input_direction.x, 0.0, input_direction.y)
	var speed := sprint_speed if Input.is_action_pressed("sprint") else walk_speed
	var horizontal := Vector2(velocity.x, velocity.z)
	var goal := Vector2(direction.x, direction.z) * speed
	var rate := deceleration if input_direction.is_zero_approx() else acceleration
	horizontal = horizontal.move_toward(goal, rate * delta)
	velocity.x = horizontal.x
	velocity.z = horizontal.y
	move_and_slide()
