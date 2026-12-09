
extends Node2D

const WALL_SCENE = preload("res://scenes/wall.tscn")
const WALL_SIZE = 40

func _ready() -> void:
	generate_room()


func create_wall(pos: Vector2) -> void:
	var wall = WALL_SCENE.instantiate()
	wall.position = pos
	add_child(wall)


func generate_room() -> void:
	for x in range(20, 960, WALL_SIZE):
		create_wall(Vector2(x, 20))
		create_wall(Vector2(x, 520))

	for y in range(60, 500, WALL_SIZE):
		create_wall(Vector2(20, y))
		create_wall(Vector2(940, y))

	create_wall(Vector2(20, 480))
	create_wall(Vector2(940, 480))
