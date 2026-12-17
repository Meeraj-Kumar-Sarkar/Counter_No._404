extends SceneTree

const OFFICE_FLOOR := preload("res://scenes/levels/office_floor.tscn")

var _failures := 0


func _initialize() -> void:
	_run.call_deferred()


func _run() -> void:
	# Empty scene probes exercise attachment without supplying substitute art.
	var model := PackedScene.new()
	var origin := Node3D.new()
	var packed := model.pack(origin)
	origin.free()
	_check(packed == OK, "Integration probe can be instanced")

	var finish := StandardMaterial3D.new()
	var office: Node3D = OFFICE_FLOOR.instantiate()
	_check_glazing_import(office.get("fixed_window_model"))
	office.set("fixed_window_model", model)
	office.set("fluorescent_fitting_model", model)
	office.set("floor_material", finish)
	root.add_child(office)

	await physics_frame
	await physics_frame

	var floor := office.get_node("Greybox/OfficeFloor")
	var floor_mesh := floor.find_children("*", "MeshInstance3D", true, false).front() as MeshInstance3D
	_check(floor_mesh != null and floor_mesh.mesh.surface_get_material(0) == finish, "Floor uses the supplied material")
	_check_windows(office)
	_check_fittings(office)
	office.free()

	if _failures == 0:
		print("PASS: replaceable architecture visuals preserve window collision and emitter placement")
	quit(int(_failures > 0))


func _check_glazing_import(model: PackedScene) -> void:
	_check(model != null, "The office uses the delivered window model")
	if model == null:
		return
	var window := model.instantiate()
	var frame := window.find_child("FixedSteelWindow", true, false) as MeshInstance3D
	_check(frame != null and frame.mesh.get_surface_count() == 2, "Window has separate steel and glass surfaces")
	if frame != null and frame.mesh.get_surface_count() == 2:
		var steel := frame.mesh.surface_get_material(0) as BaseMaterial3D
		var glass := frame.mesh.surface_get_material(1) as BaseMaterial3D
		_check(steel != null and steel.transparency == BaseMaterial3D.TRANSPARENCY_DISABLED, "Steel can cast shadows")
		_check(glass != null and glass.transparency == BaseMaterial3D.TRANSPARENCY_ALPHA, "Glass has no shadow depth prepass")
	window.free()


func _check_windows(office: Node3D) -> void:
	var windows := office.get_node("WindowOpenings").find_children("*", "Marker3D")
	_check(windows.size() == 4, "Four window mounts are present")
	var space := office.get_world_3d().direct_space_state
	for window: Marker3D in windows:
		var visual := window.get_node_or_null("Visual") as Node3D
		_check(visual != null and visual.transform.is_equal_approx(Transform3D.IDENTITY), "%s uses the sill origin" % window.name)

		var pane := window.get_node_or_null("%sPane" % window.name) as StaticBody3D
		_check(pane != null and not pane.has_node("PlaceholderPane"), "%s omits the temporary pane visual" % window.name)
		var center := window.global_position + Vector3.UP * 0.6
		var inward := -window.global_basis.z
		var ray := PhysicsRayQueryParameters3D.create(center + inward, center - inward, 1)
		var hit := space.intersect_ray(ray)
		_check(pane != null and hit.get("collider") == pane, "%s still blocks interaction" % window.name)


func _check_fittings(office: Node3D) -> void:
	var mounts := office.get_node("Lighting/FixtureMounts").get_children()
	_check(mounts.size() == 8, "Eight fixture mounts are present")
	for mount: Marker3D in mounts:
		var visual := mount.get_node_or_null("Visual") as Node3D
		_check(visual != null and is_equal_approx(visual.global_position.y, 3.3), "%s is attached at the ceiling" % mount.name)
		var emitter := mount.get_node_or_null("Emitter") as SpotLight3D
		_check(
			emitter != null and is_equal_approx(emitter.global_position.y, 3.13)
			and (-emitter.global_basis.z).is_equal_approx(Vector3.DOWN),
			"%s keeps its downward emitter below the fitting" % mount.name
		)


func _check(condition: bool, message: String) -> void:
	if not condition:
		_failures += 1
		push_error(message)
