class_name MovementComponent
extends Node

@export var moveable: CharacterBody2D

const DIAGONAL_MOVEMENT_SCALAR: float = 0.75

const MOVEMENT_MAPPING: Dictionary = {
	Vector2.ZERO: Vector2.ZERO,
	Vector2.UP: Vector2.UP,
	Vector2.DOWN: Vector2.DOWN,
	Vector2.LEFT: Vector2.LEFT,
	Vector2.RIGHT: Vector2.RIGHT,
	Vector2(-1.0, 1.0): Vector2(-1.0, 1.0) * DIAGONAL_MOVEMENT_SCALAR,
	Vector2(1.0, -1.0): Vector2(1.0, -1.0) * DIAGONAL_MOVEMENT_SCALAR,
	Vector2(-1.0, -1.0): Vector2(-1.0, -1.0) * DIAGONAL_MOVEMENT_SCALAR,
	Vector2(1.0, 1.0): Vector2(1.0, 1.0) * DIAGONAL_MOVEMENT_SCALAR,
}

func handle_movement(direction: Vector2, speed: float) -> void:
	var normalized_direction: Vector2 = MOVEMENT_MAPPING[direction]
	moveable.velocity = normalized_direction * speed
