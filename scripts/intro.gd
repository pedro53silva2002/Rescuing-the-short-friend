extends Node2D

@onready var animation_player: AnimationPlayer = $AnimationPlayer

## Called when the node enters the scene tree for the first time.
#func _ready() -> void:
	##animation_player.connect("animation_finished", Callable(self, "_on_animation_finished"))
	#pass
#
## Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#await animation_player.animation_finished
	#get_tree().change_scene_to_file("res://scenes/game.tscn")
	##print("The animation has finished!")
#
#func _on_animation_finished(anim_name: String):
	## Check if the finished animation is the one you're interested in
	#if anim_name == "_on_animation_finished()":
		##get_tree().change_scene_to_file("res://scenes/game.tscn")
		## Do something when the animation ends
		#print("The animation has finished!")
	
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# Connect the signal to handle animation finished event
	animation_player.connect("animation_finished", Callable(self, "_on_animation_finished"))

# Called when the animation finishes
func _on_animation_finished(anim_name: String):
	# Check if the finished animation is the one you're interested in
	if anim_name == "intro":  # Replace with the name of your animation
		# Do something when the animation ends
		#print("The animation has finished!")
		# Change the scene
		get_tree().change_scene_to_file("res://scenes/game.tscn")
