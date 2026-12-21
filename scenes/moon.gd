class_name Moon
extends CharacterBody2D

@export var gravity := 200.0
@export var thrust := 400.0
@export var anti_thrust := 200.0
@export var max_fall := 150.0
@export var max_rise := 200.0

func _physics_process(delta: float):
	var acceleration := gravity
	if Input.is_action_pressed("thrust"):
		acceleration -= thrust
	if Input.is_action_pressed("anti_thrust"):
		acceleration += anti_thrust
	velocity.y += acceleration * delta
	velocity.y = clamp(velocity.y, -max_rise, max_fall)
	move_and_slide()
