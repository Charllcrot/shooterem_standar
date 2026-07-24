extends Control

var content = 0

# Called when the node enters the scene tree for the first time.
func _ready():
	Score.score = 0
	var file = 0
	if !FileAccess.file_exists("user://highscore.txt"):
		file = FileAccess.open("user://highscore.txt", FileAccess.WRITE)
		file.store_64(0)
	file = FileAccess.open("user://highscore.txt", FileAccess.READ)
	content = file.get_64()
	$VBoxContainer/HBoxContainer/Label.text = str(content)


func _on_play_button_down():
	get_tree().change_scene_to_file("res://GameScene/game_scene.tscn")

func _on_options_2_button_down():
	get_tree().quit()
