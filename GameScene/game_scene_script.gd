extends Node2D

@onready var enemy_container: Node = $EnemiesContained
@onready var timer: Timer = $Timer
@onready var player: CharacterBody2D = $player
@onready var game_over_screen = $GameOverScreen

# UI stuff
@export var points_label: Label
@export var highscore_displayer: Label

@export var enemies_scenes: Array[PackedScene]

# Called when the node enters the scene tree for the first time.
func _ready():
	Score.block_score = false
	player.connect("player_defeated", Callable(self, "player_defeated"))
	if enemies_scenes.size() == 0:
		enemies_scenes.append(Node2D.new())
		return
	var file = FileAccess.open("user://highscore.txt", FileAccess.READ)
	highscore_displayer.text = str(file.get_64())

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	points_label.text = str(Score.get_score())



func _on_timer_timeout():
	var enemy_scene = enemies_scenes.pick_random()
	var enemy = enemy_scene.instantiate()
	enemy.position = Vector2(randf_range(0, 1080), 0)
	enemy_container.add_child(enemy)


func _on_player_player_defeated():
	$UI/HBoxContainer/Label.visible = false
	$UI/HBoxContainer/Points.visible = false
	game_over_screen.visible = true
	game_over_screen._now_visible()
