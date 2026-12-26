extends Marker2D

@export var spawning : PackedScene

func _on_timer_timeout() -> void:
	$Timer.start()
	var instance = spawning.instantiate()
	var instance_location = $SpawnerPath/PathFollow2D
	instance_location.progress_ratio = randf()
	instance.position = instance_location.position
	add_child(instance)
