extends CharacterBody2D
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
#Dependencies

#Global Variables
const SPEED = 300.0
const JUMP_VELOCITY = -400.0
const DASH_VELOCITY = 700.0
const DASH_DUR = 0.2


var is_dashing = false
var facing_direction = 1



func _physics_process(delta):
	
	#Variables Define
	var direction := Input.get_axis("move_left", "move_right")
	
	#Gravity Value
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	
	#Handles Dash
	if Input.is_action_just_pressed("dash") and not is_dashing:
		dash()
	
	#Movement Position
	if is_dashing:
		pass
	else:
		if direction:
			velocity.x = direction * SPEED
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)
		
	#Character Direction
		if direction > 0:
			animated_sprite.flip_h = false
		elif direction < 0:
			animated_sprite.flip_h = true
	
	#Character Movement/Animation
	if is_dashing:
		pass
	elif is_on_floor():
		if direction == 0:
			animated_sprite.play("Idle")
		else:
			animated_sprite.play("Running")
	else:
		animated_sprite.play("Jump")
	
	move_and_slide()	

#Dashing Function.
func dash():
	is_dashing = true
	velocity.x = facing_direction * DASH_VELOCITY
	animated_sprite.play("Dash")
	await get_tree().create_timer(DASH_DUR).timeout
	is_dashing = false
	return
	
	
	
	
