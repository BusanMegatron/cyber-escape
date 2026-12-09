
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
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		print("Access card collected!")
		queue_free()
