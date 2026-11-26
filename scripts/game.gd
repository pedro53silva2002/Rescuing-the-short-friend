extends Node2D

@onready var player: CharacterBody2D = $Player
@onready var snow: GPUParticles2D = $Player/Camera2D/Snow
@onready var background_music: AudioStreamPlayer2D = $Player/Camera2D/BackgroundMusic


var background_changed = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#pass
func _physics_process(delta: float) -> void:
	#print(str(player.position.y))
	if player.position.y > 1000:
		snow.visible = false
		if !background_changed:
			var new_background = preload("res://assets/Audio/SFX/565143__blackatomproductions__cavemixa.mp3")
			background_music.stream = new_background
			background_music.play()
			background_changed = true
		
				
