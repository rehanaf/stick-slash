extends SceneTree
func _init():
	var file = FileAccess.open("res://classes.txt", FileAccess.WRITE)
	var classes = ClassDB.get_class_list()
	for c in classes:
		if c.contains("BoneAttachment") or c.contains("Bone2D"):
			file.store_line(c)
	file.close()
	quit()
