extends CharacterBody2D

@export var speed : float = 400.0
@export var gravity : float = 2000.0
var jump_speed : float = -300
var counter : float = 0.0
@onready var jump_applied : bool = false

func _physics_process(delta: float) -> void:
	
	var direction : float = Input.get_axis("ui_left","ui_right")
	var jump : bool = Input.is_action_pressed("ui_accept")
	
	#DEBUGING
	#if not velocity.y == 0 and velocity.x == 0: 
		#print("Velocity", velocity)
		#print("Direction", direction)
		#print("Jump :", jump)
		
	#gravityforce applied 
	velocity.y += gravity * delta
	#movement right & left
	velocity.x = direction * speed
	
	#if not is_on_floor():
		#print("VELOCITY",velocity,"\n")
		
		
	if not jump_applied:	
		
		if Input.is_action_just_released("ui_accept"):
			print("Sprung vorbei!\n")
			if not is_on_floor():
				gravity = 3500.0
			else:
				gravity = 2000.0
			counter = 0.0
			velocity.y = 0.0
			jump_applied = true
			
		if is_on_floor() and jump:
			print("JUMP IS PRESSED \n") 
			counter += delta
			print("COUNTER",counter,"\n")
			if counter < 0.1:
				jump_applied = false
				velocity.y =  jump_speed * 5
				print("IM SPRUNG\n")
	else:
		print("schon gesprungen!")
		if Input.is_action_just_released("ui_accept"):
			jump_applied = false
		

	move_and_slide()
