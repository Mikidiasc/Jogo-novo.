extends Area2D

# Certifique-se de que esta linha existe!
@export var portal_id : int = 0
var portal_is_locked : bool = false 

func _ready() -> void:
	add_to_group("portal")

func lock_portal() -> void:
	portal_is_locked = true
	await get_tree().create_timer(1.0).timeout
	portal_is_locked = false
