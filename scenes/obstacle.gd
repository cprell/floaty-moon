class_name Obstacles
extends Area2D

signal hit

@export var speed := 120.0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	body_entered.connect(_on_obstacle_body_entered)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.x = position.x - speed * delta
	if position.x < -32:
		queue_free()


func _on_obstacle_body_entered(body: Node) -> void:
	if body.is_in_group("moon"):
		hit.emit()
