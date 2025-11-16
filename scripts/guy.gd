extends CharacterBody2D
@onready var _animated_sprite = $AnimatedSprite2D
@onready var bullet = preload("res://bullet.tscn")
var double_jump = false

#Consty
const SPEED = 200.0
const JUMP_VELOCITY = -400.0


func _physics_process(delta: float) -> void:
	shoot($AnimatedSprite2D.flip_h)
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		_animated_sprite.play("jump")
	if Input.is_action_just_pressed("jump") and is_on_floor() == false and double_jump == false:
		velocity.y = JUMP_VELOCITY
		_animated_sprite.play("jump")
		double_jump = true
	elif is_on_floor():
		_animated_sprite.play("idle")
		double_jump = false
	if velocity.y > 0 and is_on_floor() == false:
		_animated_sprite.play("fall")
	if Input.is_action_pressed("move_left") or Input.is_action_pressed("move_right"):
		if is_on_floor():
			_animated_sprite.play("move")
		else:
			_animated_sprite.play("jump")
	elif _animated_sprite.animation == "move":
		_animated_sprite.play("idle")
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("move_left", "move_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	if direction == -1:
		_animated_sprite.flip_h = true
		$Marker2D.position.x = -15
	if direction == 1:
		_animated_sprite.flip_h = false
		$Marker2D.position.x = 15
	move_and_slide()
func shoot(dir):
	if Input.is_action_pressed("shoot"):
		var b = bullet.instantiate()
		b.init(dir)
		get_parent().add_child(b)
		b.global_position = $Marker2D.global_position
		

func _on_animated_sprite_2d_animation_finished():
	_animated_sprite.play("idle")
