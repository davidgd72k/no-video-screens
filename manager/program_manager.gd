extends Node

@export var sample_mode: bool = false
@onready var sample_timer: Timer = $SampleTimer

func _ready() -> void:
	# In Sample mode, when sample timer is timeout, this close automatically.
	sample_timer.timeout.connect(quit_program)
	
	if sample_mode:
		sample_timer.start()
	
	var current_scene = get_tree().current_scene
	if current_scene.has_node("AnimationPlayer"):
		(current_scene.get_node("AnimationPlayer") as AnimationPlayer).play("default")

func _process(delta: float) -> void:
	# Close program when press ESC key.
	if Input.is_action_just_pressed("ui_cancel"):
		quit_program()


func quit_program() -> void:
	get_tree().quit()
