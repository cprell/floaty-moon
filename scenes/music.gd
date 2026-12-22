extends AudioStreamPlayer

var sync: AudioStreamSynchronized
var active_layers := 1
var last_pos := 0.0

@export var layer_volumes: Array[float] = [0.0, -16.0, -15.0, -14.0] # dB, ein Wert pro Spur


func _ready() -> void:
	sync = stream as AudioStreamSynchronized
	for i in sync.stream_count:
		# sync.set_sync_stream_volume(i, layer_volumes[i])
		sync.set_sync_stream_volume(i, layer_volumes[i] if i == 0 else -60.0)
	play()


# Called when the node enters the scene tree for the first time.
func _process(_delta: float) -> void:
	var pos := get_playback_position()
	if pos < last_pos - 5.0:
		add_layer()
	last_pos = pos


func add_layer() -> void:
	if active_layers >= sync.stream_count:
		return # all layers active
	var layer := active_layers
	active_layers += 1
	var tween := create_tween()
	tween.tween_method(set_layer_volume.bind(layer), -30.0, layer_volumes[layer], 0.1)


func set_layer_volume(db: float, layer: int) -> void:
	sync.set_sync_stream_volume(layer, db)