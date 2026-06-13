extends SceneTree

func _init():
	var library = AnimationLibrary.new()
	
	var setup_track = func(anim, path, times, values):
		var track_idx = anim.add_track(Animation.TYPE_VALUE)
		anim.track_set_path(track_idx, path)
		anim.track_set_interpolation_type(track_idx, Animation.INTERPOLATION_LINEAR)
		for i in range(times.size()):
			anim.track_insert_key(track_idx, times[i], values[i])
			
	var r_torso = -1.5708
	var r_head = 0.0
	var r_arm_l_u = -2.87979
	var r_arm_l_l = 0.0
	var r_arm_r_u = 2.87979
	var r_arm_r_l = 0.0
	var r_leg_l_u = 1.8326
	var r_leg_l_l = 0.0
	var r_leg_r_u = 1.309
	var r_leg_r_l = 0.0

	var p_skel = "Skeleton2D:"
	var p_hip = p_skel + "Hip:"
	var p_torso = p_hip + "Torso:"
	var p_head = p_torso + "Head:"
	var p_arm_l_u = p_torso + "UpperArm_L:"
	var p_arm_l_l = p_arm_l_u + "LowerArm_L:"
	var p_arm_r_u = p_torso + "UpperArm_R:"
	var p_arm_r_l = p_arm_r_u + "LowerArm_R:"
	var p_leg_l_u = p_hip + "UpperLeg_L:"
	var p_leg_l_l = p_leg_l_u + "LowerLeg_L:"
	var p_leg_r_u = p_hip + "UpperLeg_R:"
	var p_leg_r_l = p_leg_r_u + "LowerLeg_R:"

	var anim_idle = Animation.new()
	anim_idle.length = 2.0
	anim_idle.loop_mode = Animation.LOOP_LINEAR
	
	var times_idle = [0.0, 1.0, 2.0]
	setup_track.call(anim_idle, "Skeleton2D:position", [0], [Vector2(0, -78)])
	setup_track.call(anim_idle, p_hip + "position", times_idle, [Vector2(0,0), Vector2(0,2), Vector2(0,0)])
	setup_track.call(anim_idle, p_torso + "rotation", times_idle, [r_torso, r_torso + 0.05, r_torso])
	setup_track.call(anim_idle, p_head + "rotation", times_idle, [0.0, -0.05, 0.0])
	setup_track.call(anim_idle, p_arm_l_u + "rotation", times_idle, [r_arm_l_u, r_arm_l_u - 0.1, r_arm_l_u])
	setup_track.call(anim_idle, p_arm_r_u + "rotation", times_idle, [r_arm_r_u, r_arm_r_u + 0.1, r_arm_r_u])
	setup_track.call(anim_idle, p_arm_l_l + "rotation", times_idle, [0.0, -0.05, 0.0])
	setup_track.call(anim_idle, p_arm_r_l + "rotation", times_idle, [0.0, 0.05, 0.0])
	setup_track.call(anim_idle, p_leg_l_u + "rotation", [0], [r_leg_l_u])
	setup_track.call(anim_idle, p_leg_r_u + "rotation", [0], [r_leg_r_u])
	setup_track.call(anim_idle, p_leg_l_l + "rotation", [0], [0.0])
	setup_track.call(anim_idle, p_leg_r_l + "rotation", [0], [0.0])
	library.add_animation("idle", anim_idle)
	
	var anim_walk = Animation.new()
	anim_walk.length = 1.0
	anim_walk.loop_mode = Animation.LOOP_LINEAR
	
	var t_walk = [0.0, 0.25, 0.5, 0.75, 1.0]
	setup_track.call(anim_walk, "Skeleton2D:position", [0], [Vector2(0, -78)])
	setup_track.call(anim_walk, p_hip + "position", t_walk, [Vector2(0,0), Vector2(0,-4), Vector2(0,0), Vector2(0,-4), Vector2(0,0)])
	setup_track.call(anim_walk, p_torso + "rotation", t_walk, [r_torso+0.1, r_torso+0.15, r_torso+0.1, r_torso+0.15, r_torso+0.1])
	setup_track.call(anim_walk, p_head + "rotation", t_walk, [0.0, -0.05, 0.0, -0.05, 0.0])
	
	var wl_u_for = r_leg_l_u - 0.5
	var wl_u_back = r_leg_l_u + 0.5
	var wr_u_for = r_leg_r_u - 0.5
	var wr_u_back = r_leg_r_u + 0.5
	
	setup_track.call(anim_walk, p_leg_l_u + "rotation", t_walk, [wl_u_for, r_leg_l_u, wl_u_back, r_leg_l_u, wl_u_for])
	setup_track.call(anim_walk, p_leg_r_u + "rotation", t_walk, [wr_u_back, r_leg_r_u, wr_u_for, r_leg_r_u, wr_u_back])
	setup_track.call(anim_walk, p_leg_l_l + "rotation", t_walk, [0.0, -0.5, 0.0, -0.5, 0.0])
	setup_track.call(anim_walk, p_leg_r_l + "rotation", t_walk, [0.0, 0.5, 0.0, 0.5, 0.0])
	
	var wal_u_for = r_arm_l_u + 0.8
	var wal_u_back = r_arm_l_u - 0.8
	var war_u_for = r_arm_r_u - 0.8
	var war_u_back = r_arm_r_u + 0.8
	setup_track.call(anim_walk, p_arm_l_u + "rotation", t_walk, [wal_u_back, r_arm_l_u, wal_u_for, r_arm_l_u, wal_u_back])
	setup_track.call(anim_walk, p_arm_r_u + "rotation", t_walk, [war_u_for, r_arm_r_u, war_u_back, r_arm_r_u, war_u_for])
	setup_track.call(anim_walk, p_arm_l_l + "rotation", t_walk, [0.3, 0.3, 0.3, 0.3, 0.3])
	setup_track.call(anim_walk, p_arm_r_l + "rotation", t_walk, [-0.3, -0.3, -0.3, -0.3, -0.3])
	library.add_animation("walk", anim_walk)

	var anim_run = Animation.new()
	anim_run.length = 0.6
	anim_run.loop_mode = Animation.LOOP_LINEAR
	
	var t_run = [0.0, 0.15, 0.3, 0.45, 0.6]
	setup_track.call(anim_run, "Skeleton2D:position", [0], [Vector2(0, -78)])
	setup_track.call(anim_run, p_hip + "position", t_run, [Vector2(0,0), Vector2(0,-8), Vector2(0,0), Vector2(0,-8), Vector2(0,0)])
	setup_track.call(anim_run, p_torso + "rotation", t_run, [r_torso+0.3, r_torso+0.4, r_torso+0.3, r_torso+0.4, r_torso+0.3])
	setup_track.call(anim_run, p_head + "rotation", t_run, [-0.2, -0.3, -0.2, -0.3, -0.2])
	
	var rl_u_for = r_leg_l_u - 1.0 
	var rl_u_back = r_leg_l_u + 1.2
	var rr_u_for = r_leg_r_u - 1.2 
	var rr_u_back = r_leg_r_u + 1.0 
	
	setup_track.call(anim_run, p_leg_l_u + "rotation", t_run, [rl_u_for, r_leg_l_u, rl_u_back, r_leg_l_u, rl_u_for])
	setup_track.call(anim_run, p_leg_r_u + "rotation", t_run, [rr_u_back, r_leg_r_u, rr_u_for, r_leg_r_u, rr_u_back])
	setup_track.call(anim_run, p_leg_l_l + "rotation", t_run, [0.0, -1.2, 0.0, -1.2, 0.0])
	setup_track.call(anim_run, p_leg_r_l + "rotation", t_run, [0.0, 1.2, 0.0, 1.2, 0.0])
	
	var ral_u_for = r_arm_l_u + 1.5
	var ral_u_back = r_arm_l_u - 1.5
	var rar_u_for = r_arm_r_u - 1.5
	var rar_u_back = r_arm_r_u + 1.5
	setup_track.call(anim_run, p_arm_l_u + "rotation", t_run, [ral_u_back, r_arm_l_u, ral_u_for, r_arm_l_u, ral_u_back])
	setup_track.call(anim_run, p_arm_r_u + "rotation", t_run, [rar_u_for, r_arm_r_u, rar_u_back, r_arm_r_u, rar_u_for])
	setup_track.call(anim_run, p_arm_l_l + "rotation", t_run, [0.8, 0.8, 0.8, 0.8, 0.8])
	setup_track.call(anim_run, p_arm_r_l + "rotation", t_run, [-0.8, -0.8, -0.8, -0.8, -0.8])
	library.add_animation("run", anim_run)
	
	var err = ResourceSaver.save(library, "res://src/characters/base/stickman_anims.tres")
	var f = FileAccess.open("res://err.txt", FileAccess.WRITE)
	f.store_string("Saved with error code: " + str(err))
	f.close()
	quit()
