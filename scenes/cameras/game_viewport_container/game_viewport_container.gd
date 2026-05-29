extends SubViewportContainer

func set_camera_offset(offset: Vector2) -> void:
	material.set_shader_parameter("camera_offset", offset)
