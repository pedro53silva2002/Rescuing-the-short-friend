extends Area2D

@onready var timer: Timer = $Timer

func _on_body_entered(body: Node2D) -> void:
	print("You died.")
	Engine.time_scale = 0.5
	#body.get_node("MoveShape2D").queue_free()
	timer.start(1)


func _on_timer_timeout() -> void:
	Engine.time_scale = 1
	get_tree().change_scene_to_file("res://scenes/outro.tscn")
	#get_tree().reload_current_scene()
