class_name AnimationComponent
extends Node

@export var animation_player: AnimationPlayer

var last_direction_name: String = "down"

func _get_direction(direction: Vector2) -> String:
	if direction.x > 0:
		return "right"
	elif direction.x < 0:
		return "left"
	elif direction.y > 0:
		return "down"
	elif direction.y < 0:
		return "up"
	else:
		return "idle"


func handle_animation(direction: Vector2) -> void:
	var direction_name: String = _get_direction(direction)
	if direction_name == "idle":
		animation_player.play("idle_" + last_direction_name)
	else:
		animation_player.play("move_" + direction_name)
		last_direction_name = direction_name
