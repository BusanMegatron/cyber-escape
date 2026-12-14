
extends StaticBody2D

var visual: ColorRect


func _ready() -> void:
	visual = ColorRect.new()
	visual.size = Vector2(80, 40)
	visual.position = Vector2(-40, -20)
	visual.color = Color("#B94A48")
	visual.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(visual)

	var collision = CollisionShape2D.new()
	var shape = RectangleShape2D.new()
	shape.size = Vector2(80, 40)
	collision.shape = shape
	add_child(collision)
