extends Control

@onready var game_over_label: Label = $MarginContainer/GameOver
@onready var press_jump: Label = $MarginContainer/PressJump
@onready var game_over_sound: AudioStreamPlayer2D = $GameOverSound
@onready var game_over_timer: Timer = $GameOverTimer


func _ready() -> void:
	SignalHub.tappy_died.connect(game_over)


func _unhandled_input(event: InputEvent) -> void:
	if (event.is_action_pressed("Fly") and press_jump.visible):
		GameManager.load_main_screen()
	
	
func game_over() -> void:
	game_over_label.show()
	game_over_sound.play()
	game_over_timer.start()


func _on_game_over_timer_timeout() -> void:
	game_over_label.hide()
	press_jump.show()
	
