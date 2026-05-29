class_name Player
extends CharacterBody2D

@onready var input_component: InputComponent = $InputComponent
@onready var movement_component: Node = $MovementComponent
@onready var animation_component: Node = $AnimationComponent

var speed: float = 100.0

func _physics_process(_delta: float) -> void:
	# invoke component handlers
	var direction: Vector2 = input_component.get_move_vector()
	movement_component.handle_movement(direction, speed)
	animation_component.handle_animation(direction)
	
	# calculate movement (includes delta)
	move_and_slide()
	
	# snap for rendering 2D pixel art
	global_position = global_position.round()
	
