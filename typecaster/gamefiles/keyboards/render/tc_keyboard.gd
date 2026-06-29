class_name TCKeyboard
extends Control

var default_key_args : Dictionary = {
	"key_name": "default",
	"key" : PackedVector2Array(),
	"shift" : PackedVector2Array(),
	"size" : Vector2(1.0,1.0),
	"standard_unit_px" : Vector2(32.0, 32.0),
	"button_texture" : "res://gamefiles/keyboards/default/sprites/default_1.00u_key.png",
	"button_texture_frames" : Vector2(4,1),
	"button_texture_standard_unit" : Vector2(1.0, 1.0),
	"key_texture_large_full" : "res://gamefiles/keyboards/default/sprites/default_char_16_full.png",
	"key_texture_large_full_frames" : Vector2(10,10),
	"key_texture_large_full_standard_unit" : Vector2(0.5, 0.5),
	"key_texture_large_narrow" : "res://gamefiles/keyboards/default/sprites/default_char_16_half.png",
	"key_texture_large_narrow_frames" : Vector2(10,10),
	"key_texture_large_narrow_standard_unit" : Vector2(0.25, 0.5),
	"key_texture_small_full" : "res://gamefiles/keyboards/default/sprites/default_char_8_full.png",
	"key_texture_small_full_frames" : Vector2(10,10),
	"key_texture_small_full_standard_unit" : Vector2(0.25, 0.25)
}

var default_keyboard_args : Dictionary = {
	"keyboard_name" : "keyboard_default",
	"keyboard_array" : [
		[default_key_args.duplicate(true), default_key_args.duplicate(true)],
		[default_key_args, default_key_args.duplicate(true), default_key_args.duplicate(true), default_key_args.duplicate(true)], 
		[default_key_args.duplicate(true), default_key_args.duplicate(true), default_key_args.duplicate(true)]
		],
	"keyboard_textures" : [{
		"texture_name" : "default_keyboard_texture",
		"texture_standard_unit_px" : Vector2(600, 200),
		"texture_standard_unit" : Vector2(1, 1),
		"texture_frames" : Vector2(2, 1),
		"texture_path" : "res://gamefiles/keyboards/default/sprites/default_keyboard.png"
		}]
}

var keyboard_args : Dictionary

var tckey : PackedScene


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	_preload()
	print("--> Preload Complete")
	
	_set_default_keyboard()
	print("--> Default Keyboard has been Set")
	
	_test_ready()
	pass

func _preload() -> void:
	tckey = preload("res://gamefiles/keyboards/render/tckey_control.tscn")
	return

func _test_ready() -> void:
	print("--> Ready! Begin Testing")
	
	var test_keyboard : Dictionary = _create_test_keyboard()
	set_keyboard(test_keyboard)
	return
	
func _create_test_keyboard() -> Dictionary:
	var test_keyboard : Dictionary = default_keyboard_args
	var key_counter : Vector2 = Vector2(0, 0)
	
	for row : int in test_keyboard["keyboard_array"].size():
		#print("Constructing row %s" % row)
		#print(test_keyboard["keyboard_array"][-1])	
		#print(row)
		for key : int in test_keyboard["keyboard_array"][row].size():
			#print("Key name setting")
			#print("Constructing key %d in row %d" % [key, row])
			#print("Setting test keyboard key %d%d" % [key_counter.x, key_counter.y])
			test_keyboard["keyboard_array"][row][key]["key_name"] = "test_key_%d%d" % [key_counter.x, key_counter.y]
			#print(test_keyboard["keyboard_array"][row][key]["key_name"])
			key_counter.x += 1
		key_counter.x = 0
		key_counter.y += 1
	
	#print(test_keyboard)
	#for row in test_keyboard["keyboard_array"].size():
	#	for key in test_keyboard["keyboard_array"][row].size():
	#		print("printing key names")
	#		print(row, key)
	#		print(test_keyboard["keyboard_array"][row][key]["key_name"])
	return test_keyboard

func _process(delta: float) -> void:
	return

######## Setting Functions ########
func _set_default_keyboard() -> void:	
	_set_keyboard_args(default_keyboard_args)
	print("Set Default Keyboard Textures")
	#print(default_keyboard_args["keyboard_textures"])
	
	return

func _set_default_key() -> void:
	#print("Setting Default Key Textures")
	default_key_args["key"].append_array([Vector2(5, 4)])
	default_key_args["shift"].append_array([Vector2(6, 5)])

	#print(default_key_args)
	return
	
func _set_keyboard_args(new_args : Dictionary = default_keyboard_args) -> void:
	for arg : String in new_args:
		#print("Setting Keyboard arg %s to \"%s\"" % [str(arg), str(new_args[arg])])
		keyboard_args[arg] = new_args[arg]
	return

func _set_keyboard_name(new_keyboard_name : String = default_key_args["keyboard_name"]) -> void:
	keyboard_args["keyboard_name"] = new_keyboard_name
	return
	
func _set_keyboard_array(new_keyboard_array : Array = default_key_args["keyboard_array"]) -> void:
	keyboard_args["keyboard_array"] = new_keyboard_array
	return
	
func _set_keyboard_textures(new_keyboard_textures : Array = default_key_args["keyboard_textures"]) -> void:
	keyboard_args["keyboard_textures"] = new_keyboard_textures
	return

func _add_keyboard_textures() -> void:
	var keyboard_box : BoxContainer = get_node("keyboard_margin/keyboard_container")
	var position_vector : Vector2 = Vector2(0,0)
	
	for tex : Dictionary in keyboard_args["keyboard_textures"]:
		#print(tex["texture"])
		var keyboard_texture_atlas : Texture2D = load(tex["texture_path"])
		
		var keyboard_texture_rect : TextureRect = TextureRect.new()
		keyboard_box.add_child(keyboard_texture_rect)
		keyboard_texture_rect.stretch_mode = TextureRect.STRETCH_KEEP
		
		var size_vector : Vector2 = tex["texture_standard_unit"] \
				* tex["texture_standard_unit_px"]
		var texture_frame_rect : Rect2 = Rect2(position_vector, size_vector)
		
		var keyboard_frames : AtlasTexture = AtlasTexture.new()
		keyboard_frames.atlas = keyboard_texture_atlas
		keyboard_frames.region = texture_frame_rect
		keyboard_frames.filter_clip = false
		
		keyboard_texture_rect.texture = keyboard_frames
		print("Added keyboard atlas (%s)" % [tex.texture_name])
	
func _add_keys() -> void:
	
	var keyboard_row_vbox : VBoxContainer = get_node("keyboard_margin/keyboard_rows")
	keyboard_row_vbox.set_v_size_flags(3)

	var keyboard_key_counter : Vector2 = Vector2(0,0)
	var total_keys : int = 0
	
	print("Adding keys to keyboard")
		
	for row : int in keyboard_args["keyboard_array"].size():
		print("Placing keys in row %d" % [keyboard_key_counter.y])
		var key_order : HBoxContainer = HBoxContainer.new()
		keyboard_row_vbox.add_child(key_order)
		key_order.set_h_size_flags(3)
		
		for key : int in keyboard_args["keyboard_array"][row].size():
			print("Placing key #%d, %s" % [keyboard_key_counter.x, keyboard_args["keyboard_array"][row][key]["key_name"]])
			var new_key : TCKey = tckey.instantiate()
			key_order.add_child(new_key)
			
			var new_key_args : Dictionary = keyboard_args["keyboard_array"][row][key]
			new_key.set_key(new_key_args)
			
			keyboard_key_counter.x += 1
			total_keys += 1
			
		print("set %d keys in row %d" % [keyboard_key_counter.x, keyboard_key_counter.y])
		keyboard_key_counter.x = 0
		keyboard_key_counter.y += 1	
		
	print("Placed %d total keys" % [total_keys])
	return
	
func set_keyboard(new_args: Dictionary) -> void:
	# key_args : Dictionary, The dictionary of arguments corresponding to the 
	#	 key attributes to be used in generating a new key. The argument keys
	# 	 correspond to the attributes listed above
	print("Creating new keyboard:")
	#print(new_args)
	_set_keyboard_args(new_args)
	
	print("Generating keyboard textures")
	_add_keyboard_textures()
	
	print("Adding keys")
	_add_keys()
	
	return
