extends Node3D

## Temporary collision and volumes for the supplied plan. The editable anchors
## in office_floor.tscn are independent of these replaceable visuals.
const CLEAR_HEIGHT := 3.3
const WALL_THICKNESS := 0.16
const WALL_BOTTOM := 1.03
const DOOR_HEIGHT := 2.1
const DOOR_HALF_WIDTH := 0.5

const CREAM := Color("#c8c3ac")
const LOWER_WALL := Color("#4a5a52")
const FLOOR := Color("#918d80")
const CEILING := Color("#d7d3c4")
const DESK := Color("#75604f")
const STEEL := Color("#767e72")

@onready var _geometry: Node3D = $Greybox

var _materials: Dictionary[Color, StandardMaterial3D] = {}


func _ready() -> void:
	_shell()
	_partitions()
	_placeholders()
	_wayfinding()
	_temporary_lighting()


func _shell() -> void:
	_box("OfficeFloor", Vector3(0, -0.12, -0.4), Vector3(12.36, 0.24, 13.16), FLOOR)
	_box("Ceiling", Vector3(0, CLEAR_HEIGHT + 0.09, -0.4), Vector3(12.36, 0.18, 13.16), CEILING)
	_box("EntranceLanding", Vector3(0, -0.12, 7.3), Vector3(2.7, 0.24, 2.4), FLOOR)

	_wall("North", Vector3(-6.18, 0, -6.9), Vector3(6.18, 0, -6.9))
	_wall("West", Vector3(-6.1, 0, -6.9), Vector3(-6.1, 0, 6.1))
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


func _placeholders() -> void:
	for node in $Markers.get_children():
		if node.name == &"Spawn":
			continue
		var desk := Vector3(node.position.x, 0.38, node.position.z + 0.72)
		_box("DeskPlaceholder", desk, Vector3(1.5, 0.76, 0.75), DESK)

	_box("BenchPlaceholder", Vector3(-4.75, 0.28, -1.98), Vector3(1.5, 0.56, 0.5), STEEL)
	_box("BenchPlaceholder", Vector3(-4.75, 0.28, 1.63), Vector3(1.5, 0.56, 0.5), STEEL)
	_box("RecordsCabinetPlaceholder", Vector3(-5.64, 0.925, -5.75), Vector3(0.48, 1.85, 0.9), STEEL)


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


func _temporary_lighting() -> void:
	var environment := WorldEnvironment.new()
	var settings := Environment.new()
	settings.background_mode = Environment.BG_COLOR
	settings.background_color = Color("#b6beb9")
	settings.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	settings.ambient_light_color = Color("#e2e8dc")
	settings.ambient_light_energy = 0.52
	settings.tonemap_mode = Environment.TONE_MAPPER_FILMIC
	environment.environment = settings
	add_child(environment)

	for location in [
		Vector3(-2.8, 2.96, 4.18), Vector3(2.9, 2.96, 4.18),
		Vector3(0, 2.98, 0.6), Vector3(0, 2.98, -4.55),
		Vector3(-3.74, 2.96, -0.18), Vector3(3.74, 2.96, -0.18),
		Vector3(-3.74, 2.96, -4.82), Vector3(3.74, 2.96, -4.82),
	]:
		var fixture := OmniLight3D.new()
		fixture.position = location
		fixture.light_color = Color("#ebeade")
		fixture.light_energy = 0.78
		fixture.omni_range = 4.9
		fixture.shadow_enabled = true
		_geometry.add_child(fixture)

	var daylight := DirectionalLight3D.new()
	daylight.rotation_degrees = Vector3(-30, 0, 0)
	daylight.light_color = Color("#eaf6ff")
	daylight.light_energy = 0.68
	daylight.shadow_enabled = true
	_geometry.add_child(daylight)


func _doorway(block_name: String, start: Vector3, door: Vector3, end: Vector3) -> void:
	var half_width := start.direction_to(end) * DOOR_HALF_WIDTH
	_wall(block_name, start, door - half_width)
	_wall(block_name, door + half_width, end)
	var lintel_height := CLEAR_HEIGHT - DOOR_HEIGHT
	_wall_band(block_name + "Lintel", door - half_width, door + half_width, DOOR_HEIGHT, lintel_height, CREAM)


func _wall(block_name: String, start: Vector3, end: Vector3) -> void:
	_wall_band(block_name, start, end, 0.0, WALL_BOTTOM, LOWER_WALL)
	_wall_band(block_name, start, end, WALL_BOTTOM, CLEAR_HEIGHT - WALL_BOTTOM, CREAM)


func _wall_band(block_name: String, start: Vector3, end: Vector3, base: float, height: float, color: Color) -> void:
	var span := (end - start).abs()
	var size := Vector3(maxf(span.x, WALL_THICKNESS), height, maxf(span.z, WALL_THICKNESS))
	var center := (start + end) * 0.5 + Vector3.UP * (base + height * 0.5)
	_box(block_name, center, size, color)


func _box(block_name: String, center: Vector3, size: Vector3, color: Color) -> void:
	if not _materials.has(color):
		var material := StandardMaterial3D.new()
		material.albedo_color = color
		material.roughness = 0.94
		_materials[color] = material

	var body := StaticBody3D.new()
	body.name = block_name
	body.position = center
	body.collision_mask = 2
	_geometry.add_child(body, true)

	var surface := MeshInstance3D.new()
	var mesh := BoxMesh.new()
	mesh.size = size
	mesh.material = _materials[color]
	surface.mesh = mesh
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
