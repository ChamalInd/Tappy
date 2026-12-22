extends CanvasLayer

@export var GAME: PackedScene
@export var MAIN: PackedScene

@onready var animation_player: AnimationPlayer = $AnimationPlayer

var _next_scene: PackedScene


func change_next_scene() -> void:
	get_tree().change_scene_to_packed(_next_scene)
	
	
func start_transition(next: PackedScene) -> void:
	_next_scene = next
	animation_player.play("Fade")


func load_main_screen() -> void:
	start_transition(MAIN)
	

func load_game_screen() -> void:
	start_transition(GAME)
