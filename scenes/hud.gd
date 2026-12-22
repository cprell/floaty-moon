extends CanvasLayer

@export var score: Label
@export var time: Label


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.score_increased.connect(on_score_increased)
	Global.time_increased.connect(on_time_increased)


func on_score_increased():
	score.text = "Score: %d" % Global.score


func on_time_increased():
	time.text = "Time: %d" % Global.time