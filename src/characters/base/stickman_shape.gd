@tool
extends Node2D
class_name StickmanShape

@export_enum("Circle", "Capsule") var part_type: int = 1:
	set(v):
		part_type = v
		queue_redraw()

@export var size: Vector2 = Vector2(8, 70):
	set(v):
		size = v
		queue_redraw()

@export var color: Color = Color.WHITE:
	set(v):
		color = v
		queue_redraw()

@export var center_offset: Vector2 = Vector2.ZERO:
	set(v):
		center_offset = v
		queue_redraw()

func _draw():
	if part_type == 0: # Circle
		draw_circle(center_offset, size.x / 2.0, color)
	else: # Capsule
		var radius = size.x / 2.0
		var length = size.y - size.x
		if length < 0:
			length = 0
		var rect = Rect2(center_offset.x, -radius + center_offset.y, length, size.x)
		draw_rect(rect, color)
		draw_circle(Vector2(center_offset.x, center_offset.y), radius, color)
		draw_circle(Vector2(center_offset.x + length, center_offset.y), radius, color)
