class_name InteractionTarget
extends CollisionObject3D

signal interacted

@export var action_text: String = "Interact"


func get_prompt() -> String:
	return "[E] %s" % action_text


func interact() -> void:
	interacted.emit()
