
extends Node2D

const WALL_SCENE = preload("res://scenes/wall.tscn")
const WALL_SIZE = 40
const ACCESS_CARD = preload("res://scripts/access_card.gd")
const HUD = preload("res://scripts/hud.gd")
const DOOR = preload("res://scripts/door.gd")

func _ready() -> void:
	generate_room()
	generate_obstacles()
	spawn_access_card(Vector2(800, 390))
	add_child(HUD.new())
	spawn_door(Vector2(480, 60))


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

func generate_obstacles() -> void:
	for x in range(400, 560, WALL_SIZE):
		create_wall(Vector2(x, 160))
		create_wall(Vector2(x, 360))

	for y in range(200, 320, WALL_SIZE):
		create_wall(Vector2(720, y))
		
func spawn_access_card(pos: Vector2) -> void:
	var card = ACCESS_CARD.new()
	card.position = pos
	add_child(card)

func spawn_door(pos: Vector2) -> void:
	var door = DOOR.new()
	door.position = pos
	add_child(door)
