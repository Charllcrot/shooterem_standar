extends CharacterBody2D

@export var speed: int = 100


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta):
	velocity.y = speed #??
	if position.y >= 2400:
		queue_free()
	move_and_slide()


func _die():
	$AudioStreamPlayer2D.play()
	Score.add_points(1)
	var timer: Timer = Timer.new()
	add_child(timer)
	timer.start(0.15)
	await timer.timeout
	queue_free()
