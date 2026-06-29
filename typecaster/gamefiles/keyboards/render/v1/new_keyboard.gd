extends Node


var keyboard_layout
var keyboard_layout_path = "res://gamefiles/keyboards/default/default_key_array.tscn"
# Called when the node enters the scene tree for the first time.

func _ready() -> void:
#	keyboard_layout = get_tree().get_node(keyboard_layout)
	keyboard_layout = get_node(keyboard_layout_path)
	pass

func new_keyboard():
	var keyboard_import = keyboard_layout.keyboard()
	var keyboard_rows = VBoxContainer.new()
	
	for row in keyboard_import:
		var new_row = HBoxContainer.new()
		for key_dict in row:
			var new_key = Sprite2D.new()
			print("Generated ")
			new_row.add_child(new_key)
		keyboard_rows.add_child(new_row)
