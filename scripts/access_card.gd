
extends Area2D

func _ready() -> void:
	var visual = ColorRect.new()
	visual.size = Vector2(30, 20)
	visual.position = Vector2(-15, -10)
	visual.color = Color("#E9C65E")
	visual.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(visual)

	var collision = CollisionShape2D.new()
	var shape = RectangleShape2D.new()
	shape.size = Vector2(30, 20)
	collision.shape = shape
	add_child(collision)
