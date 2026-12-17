class_name QuestManager
extends RefCounted

signal changed
signal quest_completed(quest: QuestDefinition)

enum State { LOCKED, AVAILABLE, ACTIVE, COMPLETED }

var inventory := DocumentInventory.new()
var current: QuestDefinition
var documents_processed: int = 0

var _book: QuestBook
var _states: Dictionary[StringName, State] = {}


func _init(book: QuestBook) -> void:
	_book = book
	for definition in book.definitions:
		_states[definition.id] = State.LOCKED
	_unlock_eligible()
	_activate_next()


func definitions() -> Array[QuestDefinition]:
	return _book.definitions.duplicate()


func state_of(quest_id: StringName) -> State:
	return _states.get(quest_id, State.LOCKED)


func can_complete(quest_id: StringName) -> bool:
	return (
		current != null
		and current.id == quest_id
		and inventory.has_all(current.required_items)
		and inventory.has_all(current.submitted_items)
	)


func complete_event(event_id: StringName) -> bool:
	if current == null or current.completion_event != event_id or not can_complete(current.id):
		return false

	var completed := current
	_states[completed.id] = State.COMPLETED
	current = null
	_unlock_eligible()
	_activate_next()

	# A processed document is an issued, reissued (stamped), or approved record.
	documents_processed += completed.rewards.size()
	inventory.exchange(completed.submitted_items, completed.rewards)
	changed.emit()
	quest_completed.emit(completed)
	return true


func _unlock_eligible() -> void:
	for definition in _book.definitions:
		if state_of(definition.id) != State.LOCKED:
			continue
		var eligible := true
		for prerequisite in definition.prerequisites:
			if state_of(prerequisite) != State.COMPLETED:
				eligible = false
				break
		if eligible:
			_states[definition.id] = State.AVAILABLE


func _activate_next() -> void:
	for definition in _book.definitions:
		if state_of(definition.id) == State.AVAILABLE:
			current = definition
			_states[definition.id] = State.ACTIVE
			return
