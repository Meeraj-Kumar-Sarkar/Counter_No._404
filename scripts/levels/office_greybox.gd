extends Node3D

## Temporary collision and volumes for the supplied plan. The editable anchors
## in office_floor.tscn are independent of these replaceable visuals.
const CLEAR_HEIGHT := 3.3
const WALL_THICKNESS := 0.16
const WALL_BOTTOM := 1.03
const DOOR_HEIGHT := 2.1
const DOOR_HALF_WIDTH := 0.5
const WINDOW_WIDTH := 1.48
const WINDOW_HEIGHT := 1.22

const CREAM := preload("res://resources/materials/office_cream_paint.tres")
const LOWER_WALL := preload("res://resources/materials/office_green_paint.tres")
const FLOOR := preload("res://resources/materials/office_floor.tres")
const CEILING := preload("res://resources/materials/office_ceiling.tres")
const GLAZING := preload("res://resources/materials/greybox_glazing.tres")

@onready var _geometry: Node3D = $Greybox


func _ready() -> void:
	_shell()
	_partitions()
	_wayfinding()


func _shell() -> void:
	_box("OfficeFloor", Vector3(0, -0.12, -0.4), Vector3(12.36, 0.24, 13.16), FLOOR)
	_box("Ceiling", Vector3(0, CLEAR_HEIGHT + 0.09, -0.4), Vector3(12.36, 0.18, 13.16), CEILING)
	_box("EntranceLanding", Vector3(0, -0.12, 7.3), Vector3(2.7, 0.24, 2.4), FLOOR)

	_wall_with_windows("North", Vector3(-6.18, 0, -6.9), Vector3(6.18, 0, -6.9), $WindowOpenings/North)
	_wall_with_windows("West", Vector3(-6.1, 0, -6.9), Vector3(-6.1, 0, 6.1), $WindowOpenings/West)
	_wall("East", Vector3(6.1, 0, -6.9), Vector3(6.1, 0, 6.1))
	_doorway("Entrance", Vector3(-6.18, 0, 6.1), Vector3(0, 0, 6.1), Vector3(6.18, 0, 6.1))

	for side in [-1.0, 1.0]:
		_box("LandingSide", Vector3(side * 1.28, 0.52, 7.29), Vector3(0.14, 1.04, 2.38), LOWER_WALL)
	_box("LandingEnd", Vector3(0, 0.5, 8.37), Vector3(2.7, 1.0, 0.16), LOWER_WALL)


func _partitions() -> void:
	for side in [-1.0, 1.0]:
		var partition_x: float = side * 1.13
		_wall("ReceptionPartition", Vector3(side * 6.1, 0, 2.15), Vector3(partition_x, 0, 2.15))
		_wall("InterdepartmentPartition", Vector3(side * 6.1, 0, -2.5), Vector3(partition_x, 0, -2.5))
		_doorway("NearOffice", Vector3(partition_x, 0, -2.5), Vector3(partition_x, 0, -0.5), Vector3(partition_x, 0, 2.15))
		_doorway("FarOffice", Vector3(partition_x, 0, -6.9), Vector3(partition_x, 0, -4.1), Vector3(partition_x, 0, -2.5))


func _wayfinding() -> void:
	_sign("Office of Academic Claims", Vector3(0, 2.29, 6.19), 0, 0.00235)
	_sign("Reception  •  Scholarship Intake", Vector3(-3.58, 2.55, 2.24), 0, 0.0038)
	_sign("Waiting Room", Vector3(-1.039, 2.39, -0.5), 90)
	_sign("Senior Administrative Office", Vector3(1.039, 2.39, -0.5), -90)
	_sign("Records Department", Vector3(-1.039, 2.39, -4.1), 90)
	_sign("Document Verification", Vector3(1.039, 2.39, -4.1), -90)
	_sign("← Records     Verification →", Vector3(0, 1.97, -6.808), 0, 0.003)
	_sign("Entrance / Exit", Vector3(0, 2.39, 6.009), 180)
	_sign("Please do not ask about processing time.", Vector3(3.62, 1.83, 2.24), 0)
	_sign("Lunch break timings subject to lunch.", Vector3(-4.45, 1.83, -2.409), 0)


func _wall_with_windows(block_name: String, start: Vector3, end: Vector3, openings: Node3D) -> void:
	var along := start.direction_to(end)
	var half_window := along * (WINDOW_WIDTH * 0.5)
	var pane_size := along.abs() * WINDOW_WIDTH
	pane_size += Vector3.UP * WINDOW_HEIGHT + along.cross(Vector3.UP).abs() * 0.028
	var cursor := start
	# Markers are ordered along the wall and placed at the sill center.
	for window: Marker3D in openings.get_children():
		var sill := window.position
		var ground := Vector3(sill.x, 0.0, sill.z)
		var left := ground - half_window
		var right := ground + half_window
		_wall(block_name, cursor, left)
		_wall(block_name + "Sill", left, right, sill.y)
		var head := sill.y + WINDOW_HEIGHT
		_wall_band(block_name + "Header", left, right, head, CLEAR_HEIGHT - head, CREAM)

		# The temporary frosted pane blocks the player and interaction ray, but passes sunlight.
		var center := sill + Vector3.UP * (WINDOW_HEIGHT * 0.5) + window.basis.z * 0.05
		_box(window.name + "Pane", center, pane_size, GLAZING, false)
		cursor = right
	_wall(block_name, cursor, end)


func _doorway(block_name: String, start: Vector3, door: Vector3, end: Vector3) -> void:
	var half_width := start.direction_to(end) * DOOR_HALF_WIDTH
	_wall(block_name, start, door - half_width)
	_wall(block_name, door + half_width, end)
	var lintel_height := CLEAR_HEIGHT - DOOR_HEIGHT
	_wall_band(block_name + "Lintel", door - half_width, door + half_width, DOOR_HEIGHT, lintel_height, CREAM)


func _wall(block_name: String, start: Vector3, end: Vector3, height: float = CLEAR_HEIGHT) -> void:
	_wall_band(block_name, start, end, 0.0, WALL_BOTTOM, LOWER_WALL)
	_wall_band(block_name, start, end, WALL_BOTTOM, height - WALL_BOTTOM, CREAM)


func _wall_band(block_name: String, start: Vector3, end: Vector3, base: float, height: float, material: Material) -> void:
	var span := (end - start).abs()
	var size := Vector3(maxf(span.x, WALL_THICKNESS), height, maxf(span.z, WALL_THICKNESS))
	var center := (start + end) * 0.5 + Vector3.UP * (base + height * 0.5)
	_box(block_name, center, size, material)


func _box(block_name: String, center: Vector3, size: Vector3, material: Material, casts_shadow: bool = true) -> void:
	var body := StaticBody3D.new()
	body.name = block_name
	body.position = center
	body.collision_mask = 2
	_geometry.add_child(body, true)

	var surface := MeshInstance3D.new()
	var mesh := BoxMesh.new()
	mesh.size = size
	mesh.material = material
	surface.mesh = mesh
	if not casts_shadow:
		surface.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	body.add_child(surface)

	var collision := CollisionShape3D.new()
	var shape := BoxShape3D.new()
	shape.size = size
	collision.shape = shape
	body.add_child(collision)


func _sign(text: String, location: Vector3, yaw: float, pixel_scale: float = 0.0026) -> void:
	var label := Label3D.new()
	label.position = location
	label.rotation_degrees.y = yaw
	label.pixel_size = pixel_scale
	label.font_size = 42
	label.outline_size = 0
	label.modulate = Color("#1f3028")
	label.text = text
	_geometry.add_child(label)
