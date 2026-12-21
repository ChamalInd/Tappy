extends Control

@onready var game_over_label: Label = $MarginContainer/GameOver


func _ready() -> void:
	game_over_label.hide()
	SignalHub.tappy_died.connect(game_over)


func _unhandled_input(event: InputEvent) -> void:
	if (event.is_action_pressed("test")):
		GameManager.load_main_screen()
	
	
func game_over() -> void:
	game_over_label.show()
