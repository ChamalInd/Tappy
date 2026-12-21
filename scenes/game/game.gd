extends Node

@export var pipe_scene: PackedScene

@onready var upper_marker: Marker2D = $UpperMarker
@onready var lower_marker: Marker2D = $LowerMarker
@onready var pipes_holder: Node = $PipesHolder




func _unhandled_input(event: InputEvent) -> void:
	if (event.is_action_pressed("test")):
		GameManager.load_main_screen()

	
func spawn_pipes() -> void:
	var new_pipe: Pipes = pipe_scene.instantiate()
	new_pipe.position.x = upper_marker.position.x
	new_pipe.position.y = randf_range(
		lower_marker.position.y,
		upper_marker.position.y
	)
	pipes_holder.add_child(new_pipe)


func _on_pipes_spawner_timeout() -> void:
	spawn_pipes()
