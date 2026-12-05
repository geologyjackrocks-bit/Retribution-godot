extends Node

var room_number = 0
var room_type = 1
var prev_room_type = 0

const room_scenes: Array[PackedScene] = [
	preload("res://levels/level_0.tscn"),
	preload("res://levels/level_1.tscn"),
	preload("res://levels/level_2.tscn"),
	preload("res://levels/level_3.tscn")
]

var spawned_rooms: Array[Node2D] = []
var spawned_rects: Array[Rect2] = [] 

func _ready() -> void:
	var room_0: Node2D = room_scenes[0].instantiate()
	add_child(room_0)
	room_0.global_position = Vector2.ZERO
	spawned_rooms.append(room_0)
	spawned_rects.append(get_room_rect(room_0))

	var room_count = randi_range(99, 124)
	while room_number < room_count:
		if not try_spawn_next():
			break 
		room_number += 1

func try_spawn_next() -> bool:
	var options: Array[int] = [1, 2, 3]
	options.erase(prev_room_type)
	options.shuffle()

	var previous: Node2D = spawned_rooms.back()
	var prev_exit: Marker2D = previous.get_node("Exit")

	for type in options:
		var room: Node2D = room_scenes[type].instantiate()
		var entrance: Marker2D = room.get_node("Enter")

		room.position = prev_exit.global_position - entrance.position
		var rect := get_room_rect(room)

		if overlaps_existing(rect):
			room.free() 
			continue

		add_child(room)
		spawned_rooms.append(room)
		spawned_rects.append(rect)
		prev_room_type = type
		room_type = type
		return true

	return false


func get_room_rect(room: Node2D) -> Rect2:
	var layer: TileMapLayer = null
	for child in room.get_children():
		if child is TileMapLayer:
			layer = child
			break
	if layer == null:
		push_warning("null layer " + room.name)
		return Rect2(room.position, Vector2.ZERO)

	var used := layer.get_used_rect()                    #in cells
	var tile_size := Vector2(layer.tile_set.tile_size)   #pixels per cell
	var top_left := Vector2(used.position) * tile_size * layer.scale
	var size := Vector2(used.size) * tile_size * layer.scale
	return Rect2(room.position + layer.position + top_left, size)

func overlaps_existing(rect: Rect2) -> bool:
	for i in range(spawned_rects.size() - 1):
		if rect.intersects(spawned_rects[i]):
			return true
	return false
