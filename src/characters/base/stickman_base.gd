extends Node2D
class_name StickmanBase

@onready var right_hand = $Skeleton2D/Hip/Torso/UpperArm_R/LowerArm_R/RightHand
@onready var left_hand = $Skeleton2D/Hip/Torso/UpperArm_L/LowerArm_L/LeftHand

var right_weapon: Node2D = null
var left_weapon: Node2D = null

# Memasang senjata ke tangan
# weapon_scene: file .tscn senjata (contoh: preload("res://pedang.tscn"))
# is_right_hand: true untuk tangan kanan, false untuk tangan kiri
func equip_weapon(weapon_scene: PackedScene, is_right_hand: bool = true):
	var weapon = weapon_scene.instantiate()
	
	if is_right_hand:
		unequip_weapon(true) # Lepas senjata lama jika ada
		right_hand.add_child(weapon)
		right_weapon = weapon
	else:
		unequip_weapon(false)
		left_hand.add_child(weapon)
		left_weapon = weapon
		
	# Pastikan posisi senjata tepat di tengah telapak tangan
	weapon.position = Vector2.ZERO

# Melepas senjata dari tangan
func unequip_weapon(is_right_hand: bool = true):
	if is_right_hand and right_weapon != null:
		right_weapon.queue_free()
		right_weapon = null
	elif not is_right_hand and left_weapon != null:
		left_weapon.queue_free()
		left_weapon = null
