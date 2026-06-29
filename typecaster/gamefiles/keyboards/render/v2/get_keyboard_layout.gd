extends Node2D

var default_keyboard_configs : Dictionary = {
	"keyboard_name" : "default", 
	"key_array" : "default_key_array"}
	
var keyboard_path = "res://gamefiles/keyboards"
var keyboard_layout

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#test_ready()
	#ready()
	pass
	
func test_ready():
	var keyboard_configs = default_keyboard_configs
	var load_keyboard = get_node(keyboard_configs.key_array)
	var load_key_array = load_keyboard.keyboard()
	keyboard_layout = load_key_array
	print("Loaded Key Array from %s" % [keyboard_configs.keyboard_name])
	#print(keyboard_layout)
	
func ready():
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func get_keyboard(keyboard_dict : Dictionary = default_keyboard_configs) -> Dictionary:
	var keyboard_configs = keyboard_dict
	var load_keyboard = get_node(keyboard_configs.key_array)
	var load_key_dict = load_keyboard.keyboard()
	keyboard_layout = load_key_dict
	print("Loaded Key Array from %s" % [keyboard_layout.keyboard_name])
	return keyboard_layout
