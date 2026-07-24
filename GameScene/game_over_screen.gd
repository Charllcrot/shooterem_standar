extends CanvasLayer

@onready var points = $VBoxContainer/HBoxContainer/Label2
var content = 0

func _ready():
	$VBoxContainer/Label2.visible = false
	if FileAccess.file_exists("res://highscore.txt"):
		var file = FileAccess.open("user://highscore.txt", FileAccess.READ)
		content = file.get_64()
		
	else:
		var file = FileAccess.open("user://highscore.txt", FileAccess.WRITE)
		file.store_64(0)
		content = 0
		return
	
	


# Called when the node enters the scene tree for the first time.
func _now_visible():
	if Score.score > content:
		content = Score.score
		var file = FileAccess.open("user://highscore.txt", FileAccess.WRITE)
		file.store_64(content)
		
		$VBoxContainer/Label2.visible = true
		file.close()
	points.text = str(Score.get_score())



func _on_retry_button_down():
	Score.score = 0
	get_tree().reload_current_scene()


func _on_menu_button_down():
	get_tree().change_scene_to_file("res://TittleScreen/title_screen.tscn")


func _on_exit_button_down():
	get_tree().quit()
