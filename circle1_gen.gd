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
var spawned_rooms: Array[PackedScene] = []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var room_0 = room_scenes[0].instantiate()
	add_child(room_0)
	room_0.global_position = Vector2(0,0)
	spawned_rooms.append(room_0)
	var room_count = randi_range(3,4)
	while room_number < room_count:
		room_type = randi_range(1,3)
		room_number += 1
