extends CharacterBody2D

@export var GeneralSpeed: Vector2 = Vector2(120, 80)

const LEFT_BOUND := 0
const RIGHT_BOUND := 1080

var direction := 1

func _ready():
	rotation = deg_to_rad(135)

func _physics_process(__delta):
	velocity.x = GeneralSpeed.x * direction
	velocity.y = GeneralSpeed.y

	if position.x >= RIGHT_BOUND:
		direction = -1
		rotation = deg_to_rad(-135)

	elif position.x <= LEFT_BOUND:
		direction = 1
		rotation = deg_to_rad(135)
	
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
