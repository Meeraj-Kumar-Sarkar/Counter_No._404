class_name QuestDefinition
extends Resource

@export var id: StringName
@export var title: String
@export_multiline var description: String
@export var objective: String
@export var completion_event: StringName
@export var prerequisites: Array[StringName]
@export var required_items: Array[StringName]
@export var submitted_items: Array[StringName]
@export var rewards: Array[DocumentData]
