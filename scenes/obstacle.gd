class_name Obstacles
extends Area2D

signal hit


@export var gate_passed_collider: Area2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	body_entered.connect(_on_obstacle_body_entered)
	gate_passed_collider.body_entered.connect(_on_gate_passed)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.x = position.x - Global.obstacle_speed * delta
	if position.x < -32:
		queue_free()


func _on_obstacle_body_entered(body: Node) -> void:
	if body.is_in_group("moon"):
		hit.emit()


func _on_gate_passed(body: Node):
	if body.is_in_group("moon"):
		Global.gate_passed.emit()
