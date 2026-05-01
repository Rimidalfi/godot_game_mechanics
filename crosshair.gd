extends Node2D

var mouse_pos : Vector2
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# system-cursor & crosshair are hidden 
	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
	visible = false



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	global_position = get_global_mouse_position()
	if Input.is_action_just_pressed("ui_up"):
		print("Cursor visible: ", visible)
		visible = !visible
	if Input.is_action_just_pressed("ui_mouse_click"):
		mouse_pos = get_global_mouse_position()
		print("Mouse Position: ",mouse_pos)
