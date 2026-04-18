extends TextureButton

func _process(delta: float) -> void:
	rotation += 0.05 * delta
