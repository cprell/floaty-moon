extends Node2D

const Obstacle = preload("res://scenes/obstacle.tscn")

@export var timer: Timer
@export var moon: Moon
@export var hud: CanvasLayer
@export var difficulty_timer: Timer
@export var run_timer: Timer
@export var start_label: Label

enum GameState {
	PLAYING,
	READY,
	GAME_OVER
}

var state := GameState.READY

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	timer.timeout.connect(on_timer_timeout)
	difficulty_timer.timeout.connect(on_difficulty_timer_timeout)
	run_timer.timeout.connect(on_run_timer_timeout)
	Global.gate_passed.connect(on_gate_passed)
	set_state(GameState.READY)


func _unhandled_input(event: InputEvent):
	if not event.is_action_pressed("thrust"):
		return
	match state:
		GameState.READY:
			set_state(GameState.PLAYING)
		GameState.GAME_OVER:
			get_tree().paused = false
			get_tree().reload_current_scene()


func set_state(_state: GameState):
	state = _state
	match state:
		GameState.READY:
			get_tree().paused = true
		GameState.PLAYING:
			start_label.hide()
			reset_game()
			get_tree().paused = false
			spawn_obstacle()
		GameState.GAME_OVER:
			start_label.show()
			get_tree().paused = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func on_timer_timeout():
	spawn_obstacle()


func on_difficulty_timer_timeout():
	timer.wait_time = timer.wait_time - timer.wait_time * 0.05
	Global.score_bonus += 1
	Global.obstacle_speed *= 1.05
	Global.difficulty_increased.emit()

func spawn_obstacle():
	var obstacle_instance := Obstacle.instantiate()
	obstacle_instance.position = Vector2(get_viewport_rect().size.x + 32, randf_range(-100, -170))
	obstacle_instance.hit.connect(on_obstacle_hit)
	add_child(obstacle_instance)


func on_obstacle_hit():
	game_over()


func game_over():
	set_state(GameState.GAME_OVER)


func on_gate_passed():
	Global.score = Global.score + 1 + Global.score_bonus
	Global.score_increased.emit()


func on_run_timer_timeout():
	Global.time += 1
	Global.time_increased.emit()


func reset_game():
	Global.score = 0
	Global.time = 0
	Global.obstacle_speed = Global.START_SPEED
	Global.score_bonus = 0
	timer.wait_time = 1.5