extends CharacterBody2D

#oh shoot its dash time
const DASH_SPEED = 900
const DASH_TIME = 0.15
const DASH_COOLDOWN = 0.5
var is_dashing = false
var can_dash = true
var facing = "right"
var soul = 25.0
var soul_use = false
var soul_max = 25.0
var direction = 0


@onready var sprite = $Sprite2D
@onready var base_scale = sprite.scale   # (0.156, 0.234)


var speed = 300
const jump_velocity= -400.0
var cyote = 0
func cyote_frame() -> void:
	if is_on_floor():
		cyote = 25
	if not is_on_floor():
		cyote-=1
		await get_tree().create_timer(0.01).timeout

func soul_bar() -> void:
	if soul_use and not soul < 0:
		soul -= 0.1
		await get_tree().create_timer(0.01).timeout
	if not soul_use and soul < soul_max:
		soul += 0.1
		await get_tree().create_timer(0.007).timeout

func _physics_process(delta: float) -> void:
	# Add the gravity.
	cyote_frame()
	soul_bar()
	$var_lable.text = str(velocity.x)
	# $var_lable.text = str(soul)
	if not is_on_floor() and not is_dashing:
		velocity += get_gravity() * delta

#sprinting time
	speed = 25 if Input.is_action_pressed("Sprint") else 15
	

	if Input.is_action_pressed("Dash") and not soul < 0 and not is_on_floor():
		is_dashing = true
		velocity.y = 0
		if facing == "left":
			velocity.x = -500
		else:
			velocity.x = 500
	else:
		is_dashing = false
	if facing == "left" and not is_dashing:
		sprite.flip_h = true
	if facing == "right" and not is_dashing:
		sprite.flip_h = false


	if is_dashing:
		soul_use = true
	else:
		soul_use = false

	# Handle jump.
	if Input.is_action_pressed("Jump") and (is_on_floor() or cyote > 0):
		velocity.y = jump_velocity

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	if Input.is_action_pressed("Left"):
		if not velocity.x > 75:
			velocity.x -= speed
		facing = "left"
	if Input.is_action_pressed("Right"):
		if not velocity.x < -75:
			velocity.x += speed
		facing = "right"
	
	move_and_slide()
