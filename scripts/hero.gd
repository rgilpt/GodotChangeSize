extends CharacterBody2D

var speed_direction = Vector2()
const MAX_SPEED = 250.0
const SLOWDOWN = 10.0
## Add JUMP value, change the value to change how high the player jumps
const JUMP = 250.0

const GRAVITY = 400

var step = 0
@onready var animation_player: AnimationPlayer = $AnimationPlayer

func _physics_process(delta):
	velocity.y += GRAVITY * delta

	if Input.is_action_pressed("ui_left"):
		speed_direction.x = -1
	elif Input.is_action_pressed("ui_right"):
		speed_direction.x = 1
	else:
		speed_direction.x = 0
	## Add the handling of ui_up button to jump
	if Input.is_action_just_pressed("ui_up") and is_on_floor():
		velocity.y -= JUMP
	if Input.is_action_just_released("ui_accept"):
		var next_step = step + 0.25
		if next_step == 0.75:
			next_step = 0
		animation_player.play("size_change")
		animation_player.seek( next_step, true)
		animation_player.stop(true )
		step = next_step
		print(next_step)
		
	if speed_direction:
		velocity.x = speed_direction.x * MAX_SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SLOWDOWN)

	move_and_slide()
