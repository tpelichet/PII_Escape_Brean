extends TextureButton

func deselectionner():
	if material is ShaderMaterial:
		material.set_shader_parameter("actif", false)
