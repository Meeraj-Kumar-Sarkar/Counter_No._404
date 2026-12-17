class_name OfficeSession
extends Node3D

const APPLICATION: QuestBook = preload("res://resources/quests/scholarship_application.tres")
const EMPLOYEE := preload("res://scenes/npcs/office_employee.tscn")
const CONVERSATIONS: Dictionary[String, ConversationData] = {
	"Receptionist": preload("res://resources/dialogues/receptionist.tres"),
	"RecordsClerk": preload("res://resources/dialogues/records_clerk.tres"),
	"VerificationOfficer": preload("res://resources/dialogues/verification_officer.tres"),
	"SeniorOfficer": preload("res://resources/dialogues/senior_officer.tres"),
}
const STAMP_SOUND := "res://assets/audio/approval_stamp.ogg"

@onready var player: FirstPersonPlayer = $Player
@onready var office: Node3D = $OfficeFloor
@onready var interface: OfficeUI = $OfficeUI
@onready var _approval_audio: AudioStreamPlayer3D = $ApprovalAudio

var quests := QuestManager.new(APPLICATION)
var elapsed_seconds: float = 0.0
var departments_visited: Dictionary[StringName, bool] = {}

var _dialogue := DialogueRunner.new()
var _finished: bool = false


func _ready() -> void:
	var spawn: Marker3D = office.get_node("Markers/Spawn")
	player.global_transform = spawn.global_transform

	for station in CONVERSATIONS:
		var marker: Marker3D = office.get_node("Markers/" + station)
		_install_employee(marker, CONVERSATIONS[station])

	for child in office.get_node("Departments").get_children():
		var department := child as Area3D
		department.body_entered.connect(_department_entered.bind(department.name))
	var exit_zone: Area3D = office.get_node("ExitZone")
	exit_zone.body_entered.connect(_exit_entered)

	if ResourceLoader.exists(STAMP_SOUND):
		_approval_audio.stream = load(STAMP_SOUND) as AudioStream

	quests.changed.connect(_refresh_journal)
	quests.quest_completed.connect(_quest_completed)
	quests.inventory.changed.connect(_refresh_documents)
	_dialogue.opened.connect(interface.open_dialogue)
	_dialogue.line_changed.connect(interface.show_dialogue_line)
	_dialogue.closed.connect(_dialogue_closed)
	player.interactor.prompt_changed.connect(interface.set_interaction_prompt)
	interface.modal_changed.connect(_modal_changed)
	interface.dialogue_advanced.connect(_dialogue.advance)
	interface.dialogue_dismissed.connect(_dialogue.dismiss)
	interface.sensitivity_changed.connect(_set_sensitivity)
	interface.restart_requested.connect(_restart)

	_refresh_journal()
	_refresh_documents()


func _process(delta: float) -> void:
	if not _finished and player.controls_enabled:
		elapsed_seconds += delta


func _install_employee(marker: Marker3D, conversation: ConversationData) -> void:
	var employee: InteractionTarget = EMPLOYEE.instantiate()
	employee.name = conversation.npc_id
	employee.action_text = conversation.action_text
	var designation: Label3D = employee.get_node("Designation")
	designation.text = conversation.speaker
	marker.add_child(employee)
	employee.interacted.connect(_dialogue.start.bind(conversation, quests))


func _refresh_journal() -> void:
	var entries: Array[Dictionary] = []
	for quest in quests.definitions():
		var state := quests.state_of(quest.id)
		entries.append({
			"title": quest.title,
			"description": quest.description,
			"objective": quest.objective,
			"state": str(QuestManager.State.keys()[state]).capitalize(),
		})
	interface.set_journal(entries)
	if quests.current != null:
		interface.set_objective(quests.current.title, quests.current.objective)
	else:
		interface.set_objective("", "")


func _refresh_documents() -> void:
	var entries: Array[Dictionary] = []
	for item in quests.inventory.contents():
		entries.append({
			"name": item.display_name,
			"description": item.description,
			"state": item.status,
			"category": item.category,
		})
	interface.set_documents(entries)


func _dialogue_closed(completion_event: StringName) -> void:
	interface.close_dialogue()
	if not completion_event.is_empty():
		quests.complete_event(completion_event)


func _quest_completed(quest: QuestDefinition) -> void:
	for item in quest.rewards:
		if item.status == "Approved":
			if _approval_audio.stream != null:
				_approval_audio.global_position = office.get_node("Markers/SeniorOfficer").global_position
				_approval_audio.play()
			interface.show_certificate(item.display_name, item.description)


func _department_entered(body: Node3D, department: StringName) -> void:
	if body == player:
		departments_visited[department] = true


func _exit_entered(body: Node3D) -> void:
	if body != player or _finished or not quests.complete_event(&"left_office"):
		return
	_finished = true
	interface.show_completion(elapsed_seconds, departments_visited.size(), quests.documents_processed)


func _modal_changed(open: bool) -> void:
	player.set_controls_enabled(not open)


func _set_sensitivity(value: float) -> void:
	player.mouse_sensitivity = value


func _restart() -> void:
	get_tree().reload_current_scene()
