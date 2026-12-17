extends SceneTree

const BOOK: QuestBook = preload("res://resources/quests/scholarship_application.tres")
const RECEPTION: ConversationData = preload("res://resources/dialogues/receptionist.tres")
const RECORDS: ConversationData = preload("res://resources/dialogues/records_clerk.tres")
const VERIFICATION: ConversationData = preload("res://resources/dialogues/verification_officer.tres")
const SENIOR: ConversationData = preload("res://resources/dialogues/senior_officer.tres")

var _failures: int = 0
var _quests := QuestManager.new(BOOK)
var _dialogue := DialogueRunner.new()
var _visible_line: String
var _closed_event: StringName


func _initialize() -> void:
	_dialogue.closed.connect(_conversation_closed)
	_dialogue.line_changed.connect(_remember_line)

	_check(_quests.state_of(&"permission_to_apply") == QuestManager.State.ACTIVE, "Reception starts active")
	_check(_quests.state_of(&"proof_of_correctness") == QuestManager.State.LOCKED, "Verification starts locked")
	_check(not _quests.complete_event(&"left_office"), "Early exit cannot complete application")
	_check(not _quests.complete_event(&"records_issued_form"), "Forged early Records event is rejected")

	_dialogue.start(VERIFICATION, _quests)
	_check(_visible_line.contains("absent original"), "Verification gives a useful missing-form hint")
	_finish_conversation(VERIFICATION.blocked_lines.size())
	_check(_closed_event == &"", "Locked conversations submit no completion event")

	_dialogue.start(RECEPTION, _quests)
	_dialogue.advance()
	_dialogue.dismiss()
	_check(_quests.state_of(&"permission_to_apply") == QuestManager.State.ACTIVE, "Leaving mid-conversation preserves progression")
	_dialogue.start(RECEPTION, _quests)
	_finish_conversation(RECEPTION.ready_lines.size())
	_check(_quests.state_of(&"correct_form") == QuestManager.State.ACTIVE, "Records unlocks after Reception")

	_dialogue.start(RECORDS, _quests)
	_finish_conversation(RECORDS.ready_lines.size())
	_check(_owns(&"form_17b"), "Records issues the original")
	_dialogue.start(RECORDS, _quests)
	_finish_conversation(RECORDS.completed_lines.size())
	_check(_quests.documents_processed == 1 and _quests.inventory.contents().size() == 1, "Repeat visits do not duplicate paperwork")
	_check(not _quests.complete_event(&"senior_signed_certificate"), "Signature rejects the unverified original")

	_dialogue.start(VERIFICATION, _quests)
	_finish_conversation(VERIFICATION.ready_lines.size())
	_check(_owns(&"verified_form_17b") and not _owns(&"form_17b"), "Verification atomically replaces the original")
	_check(not _quests.complete_event(&"verification_stamped_form"), "A repeated stamp event is rejected")

	_dialogue.start(SENIOR, _quests)
	_finish_conversation(SENIOR.ready_lines.size())
	_check(_owns(&"eligibility_certificate") and _quests.documents_processed == 3, "Approval issues the certificate once")
	_check(_quests.complete_event(&"left_office"), "Certificate allows departure")
	_check(_quests.current == null, "Departure resolves the final objective")
	_check(not _quests.complete_event(&"left_office"), "Departure is idempotent")

	if _failures == 0:
		print("PASS: authored dialogue, cancellation, prerequisites, three documents and five quests")
	quit(int(_failures > 0))


func _owns(id: StringName) -> bool:
	var ids: Array[StringName] = [id]
	return _quests.inventory.has_all(ids)


func _conversation_closed(event: StringName) -> void:
	_closed_event = event
	if not event.is_empty():
		_quests.complete_event(event)


func _remember_line(line: String, _page: int, _total: int) -> void:
	_visible_line = line


func _finish_conversation(pages: int) -> void:
	for page in range(pages):
		_dialogue.advance()


func _check(condition: bool, message: String) -> void:
	if not condition:
		_failures += 1
		push_error(message)
