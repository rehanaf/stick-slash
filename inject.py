import re

def gen_track(idx, path, times, values, is_vector=False):
    s = f"""tracks/{idx}/type = "value"
tracks/{idx}/imported = false
tracks/{idx}/enabled = true
tracks/{idx}/path = NodePath("{path}")
tracks/{idx}/interp = 1
tracks/{idx}/loop_wrap = true
tracks/{idx}/keys = {{
"times": PackedFloat32Array({', '.join(str(t) for t in times)}),
"transitions": PackedFloat32Array({', '.join('1' for t in times)}),
"update": 0,
"""
    if is_vector:
        vals = ", ".join(f"Vector2({v[0]}, {v[1]})" for v in values)
    else:
        vals = ", ".join(str(v) for v in values)
    s += f'"values": [{vals}]\n}}\n'
    return s

r_torso = -1.5708
r_head = 0.0
r_arm_l_u = -2.87979
r_arm_l_l = 0.0
r_arm_r_u = 2.87979
r_arm_r_l = 0.0
r_leg_l_u = 1.8326
r_leg_l_l = 0.0
r_leg_r_u = 1.309
r_leg_r_l = 0.0

p_hip = "Skeleton2D/Hip:"
p_torso = p_hip + "Torso:"
p_head = p_torso + "Head:"
p_arm_l_u = p_torso + "UpperArm_L:"
p_arm_l_l = p_arm_l_u + "LowerArm_L:"
p_arm_r_u = p_torso + "UpperArm_R:"
p_arm_r_l = p_arm_r_u + "LowerArm_R:"
p_leg_l_u = p_hip + "UpperLeg_L:"
p_leg_l_l = p_leg_l_u + "LowerLeg_L:"
p_leg_r_u = p_hip + "UpperLeg_R:"
p_leg_r_l = p_leg_r_u + "LowerLeg_R:"

# --- WALK ---
t_walk = [0.0, 0.25, 0.5, 0.75, 1.0]
walk_tracks = []
walk_tracks.append(gen_track(0, "Skeleton2D:position", [0.0], [(0, -78)], True))
walk_tracks.append(gen_track(1, p_hip + "position", t_walk, [(0,0), (0,-4), (0,0), (0,-4), (0,0)], True))
walk_tracks.append(gen_track(2, p_torso + "rotation", t_walk, [r_torso+0.1, r_torso+0.15, r_torso+0.1, r_torso+0.15, r_torso+0.1]))
walk_tracks.append(gen_track(3, p_head + "rotation", t_walk, [0.0, -0.05, 0.0, -0.05, 0.0]))
walk_tracks.append(gen_track(4, p_leg_l_u + "rotation", t_walk, [r_leg_l_u-0.5, r_leg_l_u, r_leg_l_u+0.5, r_leg_l_u, r_leg_l_u-0.5]))
walk_tracks.append(gen_track(5, p_leg_r_u + "rotation", t_walk, [r_leg_r_u+0.5, r_leg_r_u, r_leg_r_u-0.5, r_leg_r_u, r_leg_r_u+0.5]))
walk_tracks.append(gen_track(6, p_leg_l_l + "rotation", t_walk, [0.0, -0.5, 0.0, -0.5, 0.0]))
walk_tracks.append(gen_track(7, p_leg_r_l + "rotation", t_walk, [0.0, 0.5, 0.0, 0.5, 0.0]))
walk_tracks.append(gen_track(8, p_arm_l_u + "rotation", t_walk, [r_arm_l_u-0.8, r_arm_l_u, r_arm_l_u+0.8, r_arm_l_u, r_arm_l_u-0.8]))
walk_tracks.append(gen_track(9, p_arm_r_u + "rotation", t_walk, [r_arm_r_u-0.8, r_arm_r_u, r_arm_r_u+0.8, r_arm_r_u, r_arm_r_u-0.8]))
walk_tracks.append(gen_track(10, p_arm_l_l + "rotation", t_walk, [0.3, 0.3, 0.3, 0.3, 0.3]))
walk_tracks.append(gen_track(11, p_arm_r_l + "rotation", t_walk, [-0.3, -0.3, -0.3, -0.3, -0.3]))

walk_anim = f"""[sub_resource type="Animation" id="Animation_walk"]
resource_name = "walk"
length = 1.0
loop_mode = 1
{''.join(walk_tracks)}
"""

# --- RUN ---
t_run = [0.0, 0.15, 0.3, 0.45, 0.6]
run_tracks = []
run_tracks.append(gen_track(0, "Skeleton2D:position", [0.0], [(0, -78)], True))
run_tracks.append(gen_track(1, p_hip + "position", t_run, [(0,0), (0,-8), (0,0), (0,-8), (0,0)], True))
run_tracks.append(gen_track(2, p_torso + "rotation", t_run, [r_torso+0.3, r_torso+0.4, r_torso+0.3, r_torso+0.4, r_torso+0.3]))
run_tracks.append(gen_track(3, p_head + "rotation", t_run, [-0.2, -0.3, -0.2, -0.3, -0.2]))
run_tracks.append(gen_track(4, p_leg_l_u + "rotation", t_run, [r_leg_l_u-1.0, r_leg_l_u, r_leg_l_u+1.2, r_leg_l_u, r_leg_l_u-1.0]))
run_tracks.append(gen_track(5, p_leg_r_u + "rotation", t_run, [r_leg_r_u+1.0, r_leg_r_u, r_leg_r_u-1.2, r_leg_r_u, r_leg_r_u+1.0]))
run_tracks.append(gen_track(6, p_leg_l_l + "rotation", t_run, [0.0, -1.2, 0.0, -1.2, 0.0]))
run_tracks.append(gen_track(7, p_leg_r_l + "rotation", t_run, [0.0, 1.2, 0.0, 1.2, 0.0]))
run_tracks.append(gen_track(8, p_arm_l_u + "rotation", t_run, [r_arm_l_u-1.5, r_arm_l_u, r_arm_l_u+1.5, r_arm_l_u, r_arm_l_u-1.5]))
run_tracks.append(gen_track(9, p_arm_r_u + "rotation", t_run, [r_arm_r_u-1.5, r_arm_r_u, r_arm_r_u+1.5, r_arm_r_u, r_arm_r_u-1.5]))
run_tracks.append(gen_track(10, p_arm_l_l + "rotation", t_run, [0.8, 0.8, 0.8, 0.8, 0.8]))
run_tracks.append(gen_track(11, p_arm_r_l + "rotation", t_run, [-0.8, -0.8, -0.8, -0.8, -0.8]))

run_anim = f"""[sub_resource type="Animation" id="Animation_run"]
resource_name = "run"
length = 0.6
loop_mode = 1
{''.join(run_tracks)}
"""

# --- IDLE ---
t_idle = [0.0, 1.0, 2.0]
idle_tracks = []
idle_tracks.append(gen_track(0, "Skeleton2D:position", [0.0], [(0, -78)], True))
idle_tracks.append(gen_track(1, p_hip + "position", t_idle, [(0,0), (0,2), (0,0)], True))
idle_tracks.append(gen_track(2, p_torso + "rotation", t_idle, [r_torso, r_torso+0.05, r_torso]))
idle_tracks.append(gen_track(3, p_head + "rotation", t_idle, [0.0, -0.05, 0.0]))
idle_tracks.append(gen_track(4, p_leg_l_u + "rotation", [0.0], [r_leg_l_u]))
idle_tracks.append(gen_track(5, p_leg_r_u + "rotation", [0.0], [r_leg_r_u]))
idle_tracks.append(gen_track(6, p_leg_l_l + "rotation", [0.0], [0.0]))
idle_tracks.append(gen_track(7, p_leg_r_l + "rotation", [0.0], [0.0]))
idle_tracks.append(gen_track(8, p_arm_l_u + "rotation", t_idle, [r_arm_l_u, r_arm_l_u-0.1, r_arm_l_u]))
idle_tracks.append(gen_track(9, p_arm_r_u + "rotation", t_idle, [r_arm_r_u, r_arm_r_u+0.1, r_arm_r_u]))
idle_tracks.append(gen_track(10, p_arm_l_l + "rotation", t_idle, [0.0, -0.05, 0.0]))
idle_tracks.append(gen_track(11, p_arm_r_l + "rotation", t_idle, [0.0, 0.05, 0.0]))

idle_anim = f"""[sub_resource type="Animation" id="Animation_k5r2y"]
resource_name = "idle"
length = 2.0
loop_mode = 1
{''.join(idle_tracks)}
"""

with open("c:/reyyxile/godot/projects/stick-slash/src/characters/base/stickman_base.tscn", "r") as f:
    content = f.read()

# Replace the old idle animation
content = re.sub(r'\[sub_resource type="Animation" id="Animation_k5r2y"\].*?(?=\[sub_resource|\[node)', idle_anim, content, flags=re.DOTALL)

# Insert the new walk and run animations before the Library
insert_pos = content.find('[sub_resource type="AnimationLibrary" id="AnimationLibrary_yptmg"]')
new_content = content[:insert_pos] + walk_anim + run_anim + content[insert_pos:]

# Update Library data
lib_data_new = """_data = {
&"RESET": SubResource("Animation_o82vs"),
&"idle": SubResource("Animation_k5r2y"),
&"run": SubResource("Animation_run"),
&"walk": SubResource("Animation_walk")
}"""
new_content = re.sub(r'_data = \{.*?\}', lib_data_new, new_content, flags=re.DOTALL)

with open("c:/reyyxile/godot/projects/stick-slash/src/characters/base/stickman_base.tscn", "w") as f:
    f.write(new_content)

print("Injected via python")
