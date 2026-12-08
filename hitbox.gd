extends Area2D



func _on_body_entered(body):
	if body.name == "Player":
		body.velocity.y = body.jump_velocity
		owner.queue_free()
