extends CharacterBody3D

@export var speed: float = 5.0
@export var gravity: float = 9.8

@onready var anim: AnimationPlayer = $AnimationPlayer

func _physics_process(delta):
	var input_dir = Vector3.ZERO

	if Input.is_action_pressed("ui_right"):
		anim.play("right_walk")
		input_dir.x += 1
	elif Input.is_action_pressed("ui_left"):
		anim.play("left_walk")
		input_dir.x -= 1
	elif Input.is_action_pressed("ui_up"):
		anim.play("back_walk")
		input_dir.z -= 1
	elif Input.is_action_pressed("ui_down"):
		anim.play("front_walk")
		input_dir.z += 1
	else:
		anim.stop()

	input_dir = input_dir.normalized()

	velocity.x = input_dir.x * speed
	velocity.z = input_dir.z * speed

	if not is_on_floor():
		velocity.y -= gravity * delta
	else:
		velocity.y = 0 

	move_and_slide()
