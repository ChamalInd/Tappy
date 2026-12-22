extends Control

@onready var score: Label = $MarginContainer/Score


func _ready() -> void:
	get_tree().paused = false
	score.text = "%04d" % ScoreManager.high_score


func _unhandled_input(event: InputEvent) -> void:
	if (event.is_action_pressed("Fly")):
		LoadingScreen.load_game_screen()
