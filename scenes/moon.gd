class_name Moon
extends CharacterBody2D

@export var gravity := 200.0
@export var thrust := 400.0
@export var anti_thrust := 190.0
@export var max_fall := 160.0
@export var max_rise := 220.0
@export var thrust_sound: AudioStreamPlayer
@export var thrust_sound_initial: AudioStreamPlayer


var fade_out: Tween
var fade_in: Tween

func _physics_process(delta: float):
	handle_sfx_for_movement()
	handle_movement(delta)


func handle_sfx_for_movement():
	if Input.is_action_just_pressed("thrust") or Input.is_action_just_pressed("anti_thrust"):
		if fade_out:
			fade_out.kill()
		if fade_in:
			fade_in.kill()
		thrust_sound.volume_db = -10.0
		thrust_sound.play()
		fade_in = create_tween()
		fade_in.tween_property(thrust_sound, "volume_db", 0, 1)
		thrust_sound_initial.play()
	elif Input.is_action_just_released("thrust") or Input.is_action_just_released("anti_thrust"):
		fade_out = create_tween()
		fade_out.tween_property(thrust_sound, "volume_db", -40.0, 0.4)
		fade_out.tween_callback(thrust_sound.stop)
		fade_in.kill()


func handle_movement(delta: float):
	var acceleration := gravity
	if Input.is_action_pressed("thrust"):
		acceleration -= thrust

	if Input.is_action_pressed("anti_thrust"):
		acceleration += anti_thrust
	velocity.y += acceleration * delta
	velocity.y = clamp(velocity.y, -max_rise, max_fall)
	move_and_slide()
