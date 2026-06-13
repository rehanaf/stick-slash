extends SceneTree

func add_track(anim, path, times, values):
	var track_idx = anim.add_track(Animation.TYPE_VALUE)
	anim.track_set_path(track_idx, path)
	anim.track_set_interpolation_type(track_idx, Animation.INTERPOLATION_LINEAR)
	for i in range(times.size()):
		anim.track_insert_key(track_idx, times[i], values[i])

func _init():
	var library = AnimationLibrary.new()
	var anim_idle = Animation.new()
	anim_idle.length = 2.0
	anim_idle.loop_mode = Animation.LOOP_LINEAR
	
	add_track(anim_idle, "Skeleton2D:position", [0.0], [Vector2(0, -78)])
	library.add_animation("idle", anim_idle)
	
	var err = ResourceSaver.save(library, "res://test_anims.tres")
	print("SAVE RESULT: ", err)
	quit()
