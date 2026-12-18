extends Node3D

## Single-storey public service hall. North is -Z.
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
@onready var _enamel := _paint("#14473f")
@onready var _brass := _paint("#d7a54b")
@onready var _graphite := _paint("#283438")
@onready var _ivory := _paint("#e3dfce")
@onready var _screen := _paint("#54b9b0")


func _ready() -> void:
	_shell()
	_partitions()
	_copy_room()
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
	_doorway("Entrance", Vector3(-6.18, 0, 6.1), Vector3(0, 0, 6.1), Vector3(6.18, 0, 6.1), 0.88)
	_box("Canopy", Vector3(0, 2.93, 6.88), Vector3(3.3, 0.12, 1.56), _enamel)
	_box("CanopyTrim", Vector3(0, 2.91, 7.67), Vector3(3.3, 0.05, 0.025), _brass)

	for side in [-1.0, 1.0]:
		_box("EntryPost", Vector3(side * 0.92, 1.05, 6.16), Vector3(0.1, 2.1, 0.24), _enamel)
		_box("LandingSide", Vector3(side * 1.28, 0.52, 7.29), Vector3(0.14, 1.04, 2.38), lower_wall_material)
	_box("LandingEnd", Vector3(0, 0.5, 8.37), Vector3(2.7, 1.0, 0.16), lower_wall_material)


func _partitions() -> void:
	# Wide walk-in opening opposite the public seating.
	_wall("Education", Vector3(-1.13, 0, 2.15), Vector3(-1.13, 0, 4.52))
	_wall_band("EducationLintel", Vector3(-1.13, 0, 4.52), Vector3(-1.13, 0, 6.1),
			DOOR_HEIGHT, CLEAR_HEIGHT - DOOR_HEIGHT, upper_wall_material)
	for side in [-1.0, 1.0]:
		var partition_x: float = side * 1.13
		_wall("ReceptionPartition", Vector3(side * 6.1, 0, 2.15), Vector3(partition_x, 0, 2.15))
		_wall("InterdepartmentPartition", Vector3(side * 6.1, 0, -2.5), Vector3(partition_x, 0, -2.5))
		_doorway("NearOffice", Vector3(partition_x, 0, -2.5), Vector3(partition_x, 0, -0.5), Vector3(partition_x, 0, 2.15))
		_doorway("FarOffice", Vector3(partition_x, 0, -6.9), Vector3(partition_x, 0, -4.1), Vector3(partition_x, 0, -2.5))


func _wayfinding() -> void:
	_sign("PUBLIC SERVICES   •   MAIN ENTRANCE", Vector3(0, 2.39, 6.21), 0, 2.9)
	_sign("MAIN EXIT", Vector3(0, 2.39, 5.99), 180, 1.6)
	_sign("01   Education Department", Vector3(-1.02, 2.4, 5.02), 90, 1.9)
	_sign("01   Education Department   /   Reception", Vector3(-3.6, 2.25, 2.26), 0, 3.6)
	_sign("02   Housing Department", Vector3(-1.02, 2.4, -4.1), 90)
	_sign("03   Civilian Identification Department", Vector3(1.02, 2.4, -4.1), -90, 2.58)
	_sign("04   Main Approval Office", Vector3(1.02, 2.4, -0.5), -90)
	_sign("Xerox Room", Vector3(-1.02, 2.4, -0.5), 90, 1.5)
	_sign("WAITING AREA", Vector3(4.6, 2.25, 2.26), 0)
	_sign("←  02 Housing     03 Civilian ID  →", Vector3(0, 1.75, -6.79), 0, 1.94)
	_sign("←  01 Education     Waiting  →", Vector3(0, 2.43, 2.22), 0, 2.05)
	_sign("←  Xerox     04 Approval  →", Vector3(0, 2.43, 0.46), 0, 2.05)
	for z in [2.22, 0.46]:
		for x in [-0.8, 0.8]:
			_detail(Vector3(x, 2.95, z), Vector3(0.025, 0.7, 0.025), _graphite)
	# Brass floor inlays lead from the entrance to the final pair of doors.
	for x in [-0.72, 0.72]:
		_detail(Vector3(x, 0.002, 0.94), Vector3(0.045, 0.003, 10.22), _brass)


func _copy_room() -> void:
	_sign("SELF SERVICE   /   A4  •  A3", Vector3(-4.1, 1.92, -2.39), 0)
	for x in [-4.9, -3.35]:
		var base := Vector3(x, 0, -1.88)
		var copier := _box_body("Copier", base + Vector3(0, 0.58, 0), Vector3(0.92, 1.16, 0.8))
		copier.set_script(InteractionTarget)
		copier.collision_layer = 5
		copier.add_to_group("copiers")
		_geometry.add_child(copier, true)
		_add_box_mesh(copier, Vector3(0.88, 0.9, 0.76), _ivory).position.y = -0.13
		_detail(base + Vector3(0, 0.92, 0), Vector3(0.92, 0.09, 0.8), _graphite)
		_detail(base + Vector3(0, 1.01, -0.06), Vector3(0.9, 0.1, 0.64), _ivory)
		_detail(base + Vector3(-0.1, 1.11, -0.08), Vector3(0.58, 0.1, 0.42), _graphite)
		_detail(base + Vector3(-0.1, 1.17, -0.08), Vector3(0.4, 0.025, 0.31), _ivory)
		_detail(base + Vector3(0, 0.7, 0.38), Vector3(0.72, 0.19, 0.02), _graphite)
		_detail(base + Vector3(-0.08, 0.63, 0.45), Vector3(0.3, 0.02, 0.16), _ivory)
		_detail(base + Vector3(0.24, 0.93, 0.405), Vector3(0.2, 0.06, 0.02), _screen)
		for y in [0.19, 0.42]:
			_detail(base + Vector3(0, y, 0.39), Vector3(0.26, 0.035, 0.04), _graphite)
	_box("SortingCounter", Vector3(-4.2, 0.43, 1.63), Vector3(2.8, 0.86, 0.74), _enamel)
	_detail(Vector3(-4.2, 0.89, 1.63), Vector3(2.86, 0.06, 0.8), _ivory)
	for x in [-5.12, -4.7, -4.28]:
		_detail(Vector3(x, 0.945, 1.62), Vector3(0.36, 0.05, 0.48), _brass)
		_detail(Vector3(x, 1.01, 1.62), Vector3(0.32, 0.08, 0.44), _ivory)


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


func _doorway(block_name: String, start: Vector3, door: Vector3, end: Vector3, radius := DOOR_HALF_WIDTH) -> void:
	var half_width := start.direction_to(end) * radius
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


func _add_box_mesh(body: Node3D, size: Vector3, material: Material) -> MeshInstance3D:
	var surface := MeshInstance3D.new()
	var mesh := BoxMesh.new()
	mesh.size = size
	mesh.material = material
	surface.mesh = mesh
	body.add_child(surface)
	return surface


func _paint(color: String) -> StandardMaterial3D:
	var material := StandardMaterial3D.new()
	material.albedo_color = Color(color)
	return material


func _detail(center: Vector3, size: Vector3, material: Material) -> MeshInstance3D:
	var surface := _add_box_mesh(_geometry, size, material)
	surface.position = center
	return surface


func _sign(text: String, location: Vector3, yaw: float, width := 2.1) -> void:
	var board := _detail(location, Vector3(width, 0.34, 0.05), _enamel)
	board.rotation_degrees.y = yaw
	var trim := _add_box_mesh(board, Vector3(width, 0.022, 0.052), _brass)
	trim.position.y = -0.15
	var label := Label3D.new()
	label.position = Vector3(0, 0.01, 0.028)
	label.font_size = 42
	var length := ThemeDB.fallback_font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, label.font_size).x
	label.pixel_size = minf(0.0042, (width - 0.16) / length)
	label.outline_size = 0
	label.modulate = Color("#fff5da")
	label.text = text
	board.add_child(label)
