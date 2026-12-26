extends Area2D

## Emitted when the meteor falls past the bottom of the screen.
signal escaped

## Fall speed in pixels per second.
const SPEED: float = 200.0

## Default viewport size (1152x648) used for the spawn range and destroy line.
const SCREEN_WIDTH: float = 1152.0
const SCREEN_BOTTOM: float = 648.0


func _ready() -> void:
	position.x = randf_range(0.0, SCREEN_WIDTH)


func _physics_process(delta: float) -> void:
	position.y += SPEED * delta
	if position.y > SCREEN_BOTTOM:
		escaped.emit()
		queue_free()