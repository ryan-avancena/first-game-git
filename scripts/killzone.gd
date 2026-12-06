extends Area2D

@onready var timer: Timer = $Timer

func _on_body_entered(body: Node2D) -> void:
	print("player dead") 
	Engine.time_scale = 0.5		# added in dying 2.0
	
	# the collision shape gets destroyed on contact, therefore can't collide with floor
	body.get_node("CollisionShape2D").queue_free() # added in dying 2.0
	
	timer.start()

func _on_timer_timeout() -> void:
	Engine.time_scale = 1	# added in dying 2.0
	get_tree().reload_current_scene()
