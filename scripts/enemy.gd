extends Node2D


@onready var ray_cast_right: RayCast2D = $RayCastRight
@onready var ray_cast_left: RayCast2D = $RayCastLeft
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var player: CharacterBody2D = $"../Player"

const SPEED = 60

var direction = 1

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if ray_cast_right.is_colliding() and ray_cast_right.get_collider() != player:
		direction = -1
		animated_sprite_2d.flip_h = false
	if ray_cast_left.is_colliding() and ray_cast_left.get_collider() != player:
		direction = 1
		animated_sprite_2d.flip_h = true
	
	animated_sprite_2d.play("walk")
	position.x += direction * SPEED * delta
