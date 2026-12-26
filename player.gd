extends CharacterBody2D

## Player movement speed in pixels per second.
const SPEED: float = 400.0


func _physics_process(_delta: float) -> void:
	var direction := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = direction * SPEED
	move_and_slide()