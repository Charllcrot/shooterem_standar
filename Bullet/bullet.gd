extends CharacterBody2D

const SPEED = 600.0

func _physics_process(delta):
	velocity.y = -SPEED
	move_and_slide()
	if position.y <= 0:
		queue_free()
	


func _on_area_2d_body_entered(body):
	if body.is_in_group("Enemy"):
		body._die()
