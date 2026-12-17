@tool
extends EditorScenePostImport


func _post_import(scene: Node) -> Object:
	for instance: MeshInstance3D in scene.find_children("*", "MeshInstance3D", true, false):
		for surface in instance.mesh.get_surface_count():
			var material := instance.mesh.surface_get_material(surface) as BaseMaterial3D
			if material != null and material.transparency == BaseMaterial3D.TRANSPARENCY_ALPHA_DEPTH_PRE_PASS:
				# The frame still casts a shadow; the translucent glass passes daylight.
				material.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	return scene
