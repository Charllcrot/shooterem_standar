extends CharacterBody2D

signal player_defeated

@export var speed = 300.0
@export var bullet_scene: PackedScene
@export var bullet_spawn: Node2D

@onready var viewport_size = get_viewport().size
@onready var shoot_sound = $shoot


func _ready():
	viewport_size = get_viewport().size

func _physics_process(delta):
	
	velocity.x = Input.get_axis("Left", "Right") * speed
	
	if position.y >= 2400:
		player_defeated.emit()
		queue_free()
	
	move_and_slide()
	position.x = clamp(position.x, 0.0, 1080)


func _on_timer_timeout():
	shoot_sound.play()
	var bullet = bullet_scene.instantiate()
	bullet.position = bullet_spawn.global_position
	get_parent().add_child(bullet)




func _on_area_2d_body_entered(body):
	if body.is_in_group("Enemy"):
		player_defeated.emit()
		# Cool particles
		queue_free()
