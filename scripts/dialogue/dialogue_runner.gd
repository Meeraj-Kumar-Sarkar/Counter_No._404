class_name DialogueRunner
extends RefCounted

signal opened(speaker: String, department: String)
signal line_changed(text: String, page: int, total: int)
signal closed(completion_event: StringName)

var _lines: Array[String] = []
var _index: int = 0
var _completion_event: StringName


func start(conversation: ConversationData, quests: QuestManager) -> void:
	if not _lines.is_empty():
		return

	# Authored quest conditions stay here even if a different line provider is
	# introduced later. Only finishing the selected authored branch submits an event.
	_completion_event = &""
	if quests.state_of(conversation.quest_id) == QuestManager.State.COMPLETED:
		_lines = conversation.completed_lines
	elif quests.can_complete(conversation.quest_id):
		_lines = conversation.ready_lines
		_completion_event = quests.current.completion_event
	else:
		_lines = conversation.blocked_lines

	if _lines.is_empty():
		return
	_index = 0
	opened.emit(conversation.speaker, conversation.department)
	_show_line()


func advance() -> void:
	if _lines.is_empty():
		return
	_index += 1
	if _index == _lines.size():
		_finish(_completion_event)
	else:
		_show_line()


func dismiss() -> void:
	if not _lines.is_empty():
		_finish(&"")


func _show_line() -> void:
	line_changed.emit(_lines[_index], _index + 1, _lines.size())


func _finish(completion_event: StringName) -> void:
	_lines = []
	_completion_event = &""
	closed.emit(completion_event)
