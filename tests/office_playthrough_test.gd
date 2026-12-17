extends SceneTree

const OFFICE := preload("res://scenes/levels/office.tscn")

var _office: OfficeSession
var _player: FirstPersonPlayer
var _failures := 0


func _initialize() -> void:
	_run.call_deferred()


func _run() -> void:
	_office = OFFICE.instantiate()
	root.add_child(_office)
	current_scene = _office
	_player = _office.player
	await _ticks(8)
	_check(_player.is_on_floor(), "Player settles onto the entrance landing")
	_check_window_colliders()
	var office_tone: AudioStreamPlayer = _office.get_node("OfficeAmbience")
	var corridor_tone: AudioStreamPlayer3D = _office.get_node("CorridorAmbience")
	_check(office_tone.playing and (office_tone.stream as AudioStreamOggVorbis).loop, "Office room tone starts and loops")
	_check(corridor_tone.playing and (corridor_tone.stream as AudioStreamOggVorbis).loop, "Corridor room tone starts and loops")
	for door in ["WaitingDoor", "SeniorDoor", "RecordsDoor", "VerificationDoor"]:
		var path := "Furnishings/%s/Model/InteriorDoor/DoorLeaf" % door
		var leaf := _office.office.get_node_or_null(path) as MeshInstance3D
		_check(
			leaf != null and is_equal_approx(leaf.rotation_degrees.y, -130.0) and leaf.has_node("LeafBody/Collision"),
			"%s has an open leaf with its own collider" % door
		)
	await _playthrough()
	if _failures == 0:
		print("PASS: office movement, raycast dialogue, modal controls and application completion")
	unload_current_scene()
	await process_frame
	# The mixer uses wall time even when the test advances with --fixed-fps.
	OS.delay_msec(120)
	await process_frame
	quit(int(_failures > 0))


func _check_window_colliders() -> void:
	var openings := _office.office.get_node("WindowOpenings")
	var world := _player.get_world_3d().direct_space_state
	var windows := openings.find_children("*", "Marker3D")
	_check(windows.size() == 4, "All four parts of the office have their planned window")
	for marker: Marker3D in windows:
		var center := marker.global_position + Vector3.UP * 0.6
		var inward := -marker.global_basis.z
		var query := PhysicsRayQueryParameters3D.create(center + inward, center - inward, 1)
		var hit := world.intersect_ray(query)
		var collider := hit.get("collider") as StaticBody3D
		_check(collider != null and collider.name == marker.name + "Pane", "Solid glazing closes %s" % marker.name)


func _playthrough() -> void:
	# Movement, interaction, and UI use the same actions as normal play.
	_player.view_camera.look_at(_player.view_camera.global_position + Vector3.FORWARD)
	await _capture("entrance")
	await _press(&"pause")
	_check(not _player.controls_enabled, "Escape pauses first-person controls")
	await _press(&"pause")
	_check(_player.controls_enabled, "Escape resumes first-person controls")
	await _walk_to(Vector2(0, 7.95))
	_check(_player.controls_enabled, "Early departure does not open the completion screen")
	await _walk_to(Vector2(0, 5.65))
	await _walk_to(Vector2(-2.55, 5.65))
	await _check_reception_occlusion()
	await _talk("Receptionist", 2, true)
	_check(_office.quests.current.id == &"permission_to_apply", "Esc dismisses dialogue without completing it")
	await _talk("Receptionist", 2)
	_check(_office.quests.current.id == &"correct_form", "Reception advances the quest")
	await _press(&"journal")
	_check(not _player.controls_enabled, "J opens a modal journal")
	await _capture("journal")
	await _press(&"journal")
	_check(_player.controls_enabled, "J closes the journal")

	await _walk_to(Vector2(0, 5.65))
	await _walk_to(Vector2(0, 1.1))
	_player.rotation.y = -PI / 2
	Input.action_press("move_forward")
	await _ticks(45)
	Input.action_release("move_forward")
	await _ticks(9)
	_check(_player.position.x > 0.3 and _player.position.x < 0.9, "The player slides to a stop at the partition")
	await _walk_to(Vector2(0, 1.1))
	await _walk_to(Vector2(0, -0.5))
	_player.view_camera.look_at(Vector3(-1.13, 1.1, -0.5))
	await _capture("waiting_door")
	await _walk_to(Vector2(-3.2, -0.5))
	_player.view_camera.look_at(Vector3(-6.1, 1.7, -0.1))
	await _capture("waiting_room")
	await _walk_to(Vector2(0, -0.5))
	await _walk_to(Vector2(0, -4.1))
	await _walk_to(Vector2(3.7, -4.1))
	await _talk("VerificationOfficer", 1)
	_check(_office.quests.current.id == &"correct_form", "Verification without paperwork leaves the Records quest active")

	await _walk_to(Vector2(-3.7, -4.1))
	await _talk("RecordsClerk", 2)
	await _press(&"documents")
	_check(not _player.controls_enabled, "Tab opens paperwork inspection")
	await _capture("documents")
	await _press(&"documents")
	_check(_player.controls_enabled, "Tab restores player input")
	await _talk("RecordsClerk", 1)
	_check(_office.quests.inventory.contents().size() == 1, "Repeat collection does not add a form")

	await _walk_to(Vector2(3.7, -4.1))
	await _talk("VerificationOfficer", 2)
	var documents := _office.quests.inventory.contents()
	_check(documents.size() == 1 and documents[0].id == &"verified_form_17b", "Verified form replaces the original")
	await _walk_to(Vector2(0, -4.1))
	await _walk_to(Vector2(0, -0.5))
	await _walk_to(Vector2(3.7, -0.5))
	await _talk("SeniorOfficer", 2)
	_check(not _player.controls_enabled, "Final approval opens the certificate")
	var stamp: AudioStreamPlayer3D = _office.get_node("ApprovalAudio")
	_check(stamp.playing and not (stamp.stream as AudioStreamOggVorbis).loop, "Approval triggers the one-shot stamp")
	await _capture("certificate")
	await _press(&"pause")
	_check(_player.controls_enabled, "Closing the certificate restores controls")

	await _walk_to(Vector2(0, -0.5))
	await _walk_to(Vector2(0, 7.6))
	_check(not _player.controls_enabled, "Exterior threshold opens the definitive completion screen")
	_check(_office.quests.current == null, "All five quests are complete")
	_check(_office.departments_visited.size() == 4, "All four administrative departments are counted once")
	_check(_office.quests.documents_processed == 3, "Completion counts three paperwork transactions")
	await _capture("completion")


func _walk_to(destination: Vector2) -> void:
	_player.view_camera.rotation = Vector3.ZERO
	Input.action_press("move_forward")
	for tick in range(450):
		var position := Vector2(_player.position.x, _player.position.z)
		if position.distance_to(destination) < 0.13:
			break
		var offset := destination - position
		_player.rotation.y = atan2(-offset.x, -offset.y)
		await physics_frame
	Input.action_release("move_forward")
	await _ticks(9)
	var final := Vector2(_player.position.x, _player.position.z)
	_check(final.distance_to(destination) < 0.25, "Walked to %s (reached %s)" % [destination, final])


func _talk(station: String, pages: int, dismiss: bool = false) -> void:
	var employee: Marker3D = _office.office.get_node("Markers/" + station)
	var target := employee.global_position + Vector3.UP * 1.62
	_player.view_camera.look_at(target)
	await _ticks(2)
	var hit := _player.interactor.get_collider() as InteractionTarget
	_check(hit != null and hit.get_parent() == employee, "Ray sees %s from the public side of the desk" % station)
	await _capture(station)
	await _press(&"interact")
	_check(not _player.controls_enabled, "Dialogue suspends player controls: " + station)
	if station == "Receptionist" and not dismiss:
		await _capture("reception_dialogue")
	if dismiss:
		await _press(&"pause")
	else:
		for _page in range(pages):
			await _press(&"interact")


func _check_reception_occlusion() -> void:
	var receptionist := _office.office.get_node("Markers/Receptionist") as Marker3D
	var aim := receptionist.global_position + Vector3.UP * 1.62
	_player.view_camera.look_at(aim)
	await _ticks(2)
	_check(_player.interactor.get_collider() is InteractionTarget, "Receptionist is in reach")

	var barrier := StaticBody3D.new()
	var blocker := CollisionShape3D.new()
	var box := BoxShape3D.new()
	box.size = Vector3(0.4, 2.2, 0.4)
	blocker.shape = box
	barrier.add_child(blocker)
	_office.add_child(barrier)
	barrier.global_position = (_player.view_camera.global_position + aim) * 0.5
	await _ticks(2)
	_check(_player.interactor.get_collider() == barrier, "A wall blocks the shared interaction ray")
	await _press(&"interact")
	_check(_player.controls_enabled, "E cannot interact through solid collision")
	barrier.queue_free()
	await _ticks(2)


func _press(action: StringName) -> void:
	var binding := InputMap.action_get_events(action)[0] as InputEventKey
	var event: InputEventKey = binding.duplicate()
	event.pressed = true
	Input.parse_input_event(event)
	await process_frame
	var release: InputEventKey = binding.duplicate()
	Input.parse_input_event(release)
	await process_frame


func _ticks(count: int) -> void:
	for _tick in range(count):
		await physics_frame


func _capture(name: String) -> void:
	var destination := OS.get_environment("OFFICE_TEST_SCREENSHOTS")
	if destination.is_empty() or DisplayServer.get_name() == "headless":
		return
	await RenderingServer.frame_post_draw
	var image := root.get_texture().get_image()
	var result := image.save_png(destination.path_join(name + ".png"))
	_check(result == OK, "Captured " + name)


func _check(condition: bool, message: String) -> void:
	if not condition:
		_failures += 1
		push_error(message)
