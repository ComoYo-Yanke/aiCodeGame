extends Node2D

const METEOR_SCENE: PackedScene = preload("res://Meteor.tscn")

var score: int = 0

@onready var spawn_timer: Timer = $SpawnTimer
@onready var player: CharacterBody2D = $Player
@onready var score_label: Label = $UI/ScoreLabel
@onready var game_over_label: Label = $UI/GameOverLabel


func _ready() -> void:
	spawn_timer.timeout.connect(_on_spawn_timer_timeout)


func _unhandled_input(event: InputEvent) -> void:
	if not get_tree().paused:
		return
	if event is InputEventKey and event.pressed and not event.echo and event.physical_keycode == KEY_R:
		get_tree().paused = false
		get_tree().reload_current_scene()


func _on_spawn_timer_timeout() -> void:
	var meteor: Area2D = METEOR_SCENE.instantiate()
	meteor.process_mode = Node.PROCESS_MODE_PAUSABLE
	meteor.body_entered.connect(_on_meteor_body_entered)
	meteor.connect(&"escaped", _on_meteor_escaped)
	add_child(meteor)


func _on_meteor_escaped() -> void:
	score += 10
	score_label.text = "Score: %d" % score


func _on_meteor_body_entered(body: Node2D) -> void:
	if body == player:
		print("Game Over!")
		game_over_label.show()
		player.hide()
		get_tree().paused = true