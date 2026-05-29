class_name GameCamera
extends Camera2D

@export var main_sub_viewport_container: SubViewportContainer
@export var follow_speed: float = 10.0

var smoothed_camera_pos: Vector2
var follow_target: Node2D

func _apply_subpixel_offset(smoothed_pos: Vector2) -> void:
	var subpixel_offset: Vector2= smoothed_pos.round() - smoothed_pos
	main_sub_viewport_container.set_camera_offset(subpixel_offset)

func _update_camera_position(smoothed_pos: Vector2) -> void:
	global_position = smoothed_pos.round()

func _ready() -> void:
	follow_target = get_tree().get_first_node_in_group("player")
	global_position = follow_target.global_position

func _process(delta: float) -> void:
	smoothed_camera_pos = smoothed_camera_pos.lerp(follow_target.global_position, delta * follow_speed)
	
	_apply_subpixel_offset(smoothed_camera_pos)
	_update_camera_position(smoothed_camera_pos)
