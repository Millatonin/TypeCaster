extends Node


var keyboard_layout_dict
var keyboard_layout_path = "get_keyboard_layout"
var default_keyboard_configs : Dictionary = {
	"keyboard_name" : "default", 
	"key_array" : "res://gamefiles/keyboards/default/default_key_array.tscn"}

# Called when the node enters the scene tree for the first time.

func _ready() -> void:
#	keyboard_layout = get_tree().get_node(keyboard_layout)
	keyboard_layout_dict = get_node(keyboard_layout_path).get_keyboard()
	print("Getting Keyboard Layout from %s" % [keyboard_layout_dict.keyboard_name])
	new_keyboard(keyboard_layout_dict)
	

func new_keyboard(keyboard_configs : Dictionary):
	print(keyboard_configs.keys())
	var keyboard_margin = get_node("keyboard_margin")
	var keyboard_name = keyboard_configs.keyboard_name
	var keyboard_array = keyboard_configs.keyboard_array
	
	var keyboard_rows = VBoxContainer.new()
	
	keyboard_margin.add_child(keyboard_rows)
	
	var row_counter = 1
	var key_offset = 0
	
	for row in keyboard_array:
		print("Constructing row %d" % [row_counter])
		var new_row = HBoxContainer.new()
		for key_dict in row:
			print("Constructing key %s" % [key_dict.char])
			var new_key_constructor = get_node("new_key")
			var new_key = new_key_constructor.configure_key(key_dict, keyboard_name)
			print(new_key)
			print("Generated %s" % [key_dict.char])
			new_row.reparent(new_key)
		keyboard_rows.reparent(new_row)
		row_counter += 1
