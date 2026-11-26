extends CharacterBody2D



const SPEED = 200.0
const JUMP_VELOCITY = -400.0
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var move_shape_2d: CollisionShape2D = $MoveShape2D
@onready var move_collide_2d: CollisionShape2D = $ColliderZone/MoveCollide2D
@onready var area2d: Area2D = $ColliderZone
@onready var player: CharacterBody2D = $"."
@onready var timer: Timer = $Timer
@onready var walking: AudioStreamPlayer2D = $walking




const CROUCH_COLLISION_SHAPE = preload("res://resources/crouch_collision_shape.tres")
const IDLE_COLLISION_SHAPE = preload("res://resources/idle_collision_shape.tres")

var score = 0

var is_crouching = false
var roof = false
var walk_changed = false
var is_attacking = false
var health_points = 5


func _ready():
	# Connect the 'body_exited' signal to a function
	area2d.connect("body_exited", Callable(self, "_on_body_exited"))

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
			animated_sprite_2d.play("jump")
			velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("move_left", "move_right")
	var sprinting := Input.is_action_pressed("sprint")
	var attack_duration = 2.0  # Duration of the attack animation (in seconds)
	#if unstandable(delta):
		#while(unstandable(delta)):
			#crouch()
			#animated_sprite_2d.play("crouch")
	#has_a_roof(delta)
	# Change the audio stream based on player position
	if player.position.y > 1000:
		# Switch the audio stream when the player crosses a certain position
		if !walk_changed:
			var new_walk = preload("res://assets/Audio/SFX/659428__sadiquecat__stick-though-spider-web.wav")
			walking.stream = new_walk
			walk_changed = true
			#print("Switching to snow walking audio")

	if velocity.length() != 0:
		# if the footstep audio isn't playing, play the audio
		if !walking.playing:
			##snow_walking.pitch_scale = randf_range(.8, 1.2)
			walking.play()
			#print("playing")

	if Input.is_action_just_pressed("crouch"):
		crouch()
	elif Input.is_action_just_released("crouch"):
		stand()
		#has_a_roof(delta)
	
	if Input.is_action_just_pressed("attack"):
		is_attacking = true
		animated_sprite_2d.play("attack1")
		#Engine.time_scale = 0.5
		#body.get_node("MoveShape2D").queue_free()
		timer.start(0.7)
	#elif Input.is_action_just_released("attack"):
		#await animated_sprite_2d.animation_finished
	else:
		if !is_attacking:
			if direction != 0:
				if is_crouching or roof:
					crouch()
					#score += 1
					#print("Score " + str(score))
					animated_sprite_2d.play("crouch_walk")
					velocity.x = direction * (SPEED * 0.5)
				else:
					if sprinting:
						stand()
						animated_sprite_2d.play("run")
						velocity.x = direction * SPEED * 2
					else:
						stand()
						animated_sprite_2d.play("walk")
						velocity.x = direction * SPEED
				animated_sprite_2d.flip_h = direction < 0
			else:
				walking.stop()
				#print("not playing")
				if is_crouching or roof:
					crouch()
					animated_sprite_2d.play("crouch")
				else:
					#print("Score " + str(score))
					stand()
					if not is_on_floor() and velocity.y > 0:
						animated_sprite_2d.play("fall")
						#snow_walking.stop()
					else:
						animated_sprite_2d.play("idle")
						#snow_walking.stop()
				velocity.x = move_toward(velocity.x, 0, SPEED)
		
	#if direction > 0:
		#animated_sprite_2d.play("walk")
		#animated_sprite_2d.flip_h = false
	#elif direction < 0:
		#animated_sprite_2d.play("walk")
		#animated_sprite_2d.flip_h = true
	
		
	#if !direction:
		#animated_sprite_2d.play("idle")
	
	#if direction:
		#velocity.x = direction * SPEED

	move_and_slide()
	
	
func _on_timer_timeout() -> void:
	is_attacking = false
	
func crouch():
	if is_crouching:
		return
	is_crouching = true
	move_shape_2d.shape = CROUCH_COLLISION_SHAPE
	move_shape_2d.position.y = -12
	move_collide_2d.shape = CROUCH_COLLISION_SHAPE
	move_collide_2d.position.y = -12
	
func stand():
	if !is_crouching:
		return
	is_crouching = false
	move_shape_2d.shape = IDLE_COLLISION_SHAPE
	move_shape_2d.position.y = -16
	move_collide_2d.shape = IDLE_COLLISION_SHAPE
	move_collide_2d.position.y = -16
	
func _on_collider_zone_body_entered(body: Node2D) -> void:
	#await get_tree().create_timer(2).timeout  # Wait for 2 seconds
	if body != CharacterBody2D and roof:
		is_crouching = true
		move_shape_2d.shape = CROUCH_COLLISION_SHAPE
		move_shape_2d.position.y = -12
		move_collide_2d.shape = CROUCH_COLLISION_SHAPE
		move_collide_2d.position.y = -12
	
	
func _input(event:InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			animated_sprite_2d.play("attack1")

	
	
#func play_animation(animation) -> void:
#	if 
	#var collision_info = move_and_collide(velocity * delta)
	#if collision_info:
		#collision_shape_2d.shape = CROUCH_COLLISION_SHAPE
		#collision_shape_2d.position.y = -12
		#roof = true
		##velocity = velocity_vector.bounce(collision_info.get_normal())
	#else:
		##collision_shape_2d.shape = IDLE_COLLISION_SHAPE
		##collision_shape_2d.position.y = -16
		#score+=1
		#print("Score " + str(score))
		#roof = false
	


#func _on_collider_zone_body_entered(body: Node2D) -> void:
	#collision_shape_2d.shape = CROUCH_COLLISION_SHAPE
	#collision_shape_2d.position.y = -12
	#roof = true
