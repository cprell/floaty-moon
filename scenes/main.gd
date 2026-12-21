extends Node2D

const Obstacle = preload("res://scenes/obstacle.tscn")

@export var timer: Timer

@export var moon: Moon

enum GameState {
	PLAYING,
	READY,
	GAME_OVER
}

var state := GameState.READY

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	timer.timeout.connect(on_timer_timeout)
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
			get_tree().paused = false
			spawn_obstacle()
		GameState.GAME_OVER:
			get_tree().paused = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func on_timer_timeout():
	spawn_obstacle()


func spawn_obstacle():
	var obstacle_instance := Obstacle.instantiate()
	obstacle_instance.position = Vector2(get_viewport_rect().size.x + 32, randf_range(-95, -175))
	obstacle_instance.hit.connect(on_obstacle_hit)
	add_child(obstacle_instance)


func on_obstacle_hit():
	print("Obstacle hit!")
	game_over()


func game_over():
	set_state(GameState.GAME_OVER)