extends Node

signal score_changed(new_score)

var block_score: bool  = false
@export var score: int = 0

func add_points(amount: int) -> void:
	if block_score:
		return
	score += amount
	emit_signal("score_changed", score)

func get_score() -> int:
	return score
