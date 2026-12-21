extends Node

var _score: int = 0
var high_score: int = 0:
	set(value):
		if (value > high_score):
			high_score = value


func _ready() -> void:
	SignalHub.tappy_died.connect(on_tappy_died)
	

func reset() -> void:
	_score = 0
	
	
func on_tappy_died() -> void:
	high_score = _score
	reset()


func add_point() -> void:
	_score += 1
	SignalHub.emit_point_scored(_score)
