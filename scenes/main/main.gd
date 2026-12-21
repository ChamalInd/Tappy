extends Control

func _ready() -> void:
	get_tree().paused = false


func _unhandled_input(event: InputEvent) -> void:
	if (event.is_action_pressed("Fly")):
		GameManager.load_game_screen()
