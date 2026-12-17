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
const PANE_SIZE := Vector3(WINDOW_WIDTH, WINDOW_HEIGHT, 0.028)

const CREAM := preload("res://resources/materials/office_cream_paint.tres")
const LOWER_WALL := preload("res://resources/materials/office_green_paint.tres")
const FLOOR := preload("res://resources/materials/office_floor.tres")
const CEILING := preload("res://resources/materials/office_ceiling.tres")
const GLAZING := preload("res://resources/materials/greybox_glazing.tres")

@export_group("Surface Materials")
@export var floor_material: Material = FLOOR
@export var upper_wall_material: Material = CREAM
@export var lower_wall_material: Material = LOWER_WALL
@export var ceiling_material: Material = CEILING

@export_group("Imported Visuals")
## Origin at the sill midpoint; public face toward local -Z.
@export var fixed_window_model: PackedScene
## Origin at the top mounting face; fitting extends down toward local -Y.
@export var fluorescent_fitting_model: PackedScene

@onready var _geometry: Node3D = $Greybox


func _ready() -> void:
	_shell()
	_partitions()
	_wayfinding()
	if fluorescent_fitting_model != null:
		for mount: Marker3D in $Lighting/FixtureMounts.get_children():
			_add_imported_visual(mount, fluorescent_fitting_model)


func _shell() -> void:
	_box("OfficeFloor", Vector3(0, -0.12, -0.4), Vector3(12.36, 0.24, 13.16), floor_material)
	_box("Ceiling", Vector3(0, CLEAR_HEIGHT + 0.09, -0.4), Vector3(12.36, 0.18, 13.16), ceiling_material)
	_box("EntranceLanding", Vector3(0, -0.12, 7.3), Vector3(2.7, 0.24, 2.4), floor_material)

	_wall_with_windows("North", Vector3(-6.18, 0, -6.9), Vector3(6.18, 0, -6.9), $WindowOpenings/North)
	_wall_with_windows("West", Vector3(-6.1, 0, -6.9), Vector3(-6.1, 0, 6.1), $WindowOpenings/West)
	_wall("East", Vector3(6.1, 0, -6.9), Vector3(6.1, 0, 6.1))
	_doorway("Entrance", Vector3(-6.18, 0, 6.1), Vector3(0, 0, 6.1), Vector3(6.18, 0, 6.1))

	for side in [-1.0, 1.0]:
		_box("LandingSide", Vector3(side * 1.28, 0.52, 7.29), Vector3(0.14, 1.04, 2.38), lower_wall_material)
	_box("LandingEnd", Vector3(0, 0.5, 8.37), Vector3(2.7, 1.0, 0.16), lower_wall_material)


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
		_wall_band(block_name + "Header", left, right, head, CLEAR_HEIGHT - head, upper_wall_material)
		_add_window_pane(window)
		cursor = right
	_wall(block_name, cursor, end)


func _add_window_pane(window: Marker3D) -> void:
	# The blocker stays in place regardless of which visual is fitted.
	var center := Vector3(0, WINDOW_HEIGHT * 0.5, 0.05)
	var pane := _box_body(window.name + "Pane", center, PANE_SIZE)
	window.add_child(pane)
	if not _add_imported_visual(window, fixed_window_model):
		var placeholder := _add_box_mesh(pane, PANE_SIZE, GLAZING)
		placeholder.name = &"PlaceholderPane"
		placeholder.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF


func _add_imported_visual(mount: Marker3D, model: PackedScene) -> bool:
	if model == null or not model.can_instantiate():
		return false
	var visual := model.instantiate()
	if visual is not Node3D:
		visual.free()
		push_warning("Architecture visual at %s must be a 3D scene." % mount.name)
		return false

	visual.name = &"Visual"
	mount.add_child(visual)
	return true


func _doorway(block_name: String, start: Vector3, door: Vector3, end: Vector3) -> void:
	var half_width := start.direction_to(end) * DOOR_HALF_WIDTH
	_wall(block_name, start, door - half_width)
	_wall(block_name, door + half_width, end)
	var lintel_height := CLEAR_HEIGHT - DOOR_HEIGHT
	_wall_band(block_name + "Lintel", door - half_width, door + half_width, DOOR_HEIGHT, lintel_height, upper_wall_material)


func _wall(block_name: String, start: Vector3, end: Vector3, height: float = CLEAR_HEIGHT) -> void:
	_wall_band(block_name, start, end, 0.0, WALL_BOTTOM, lower_wall_material)
	_wall_band(block_name, start, end, WALL_BOTTOM, height - WALL_BOTTOM, upper_wall_material)


func _wall_band(block_name: String, start: Vector3, end: Vector3, base: float, height: float, material: Material) -> void:
	var span := (end - start).abs()
	var size := Vector3(maxf(span.x, WALL_THICKNESS), height, maxf(span.z, WALL_THICKNESS))
	var center := (start + end) * 0.5 + Vector3.UP * (base + height * 0.5)
	_box(block_name, center, size, material)


func _box(block_name: String, center: Vector3, size: Vector3, material: Material) -> void:
	var body := _box_body(block_name, center, size)
	_geometry.add_child(body, true)
	_add_box_mesh(body, size, material)


func _box_body(block_name: String, center: Vector3, size: Vector3) -> StaticBody3D:
	var body := StaticBody3D.new()
	body.name = block_name
	body.position = center
	body.collision_mask = 2

	var collision := CollisionShape3D.new()
	var shape := BoxShape3D.new()
	shape.size = size
	collision.shape = shape
	body.add_child(collision)
	return body


func _add_box_mesh(body: StaticBody3D, size: Vector3, material: Material) -> MeshInstance3D:
	var surface := MeshInstance3D.new()
	var mesh := BoxMesh.new()
	mesh.size = size
	mesh.material = material
	surface.mesh = mesh
	body.add_child(surface)
	return surface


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
