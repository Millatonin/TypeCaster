
extends Node2D

# Scene which generates a TCKey object with the following attributes
# key_name : String, The unique identifier related to the keyboard key this object represents
# key : String, The string of characters to be displayed as unmodified key input sprite i.e. "2"
# shift: String, The string of characters to be displayed as the shift-modified key input sprite i.e. "@"
# size : Vector2D, the vector of floats describing the height and width of a key in standard key units
# *_texture : Texture2D the textures used for each sprite used in constructing the layered key display

var default_key_args : Dictionary = {
	"key_name": "default",
	"key" : PackedVector2Array(),
	"shift" : PackedVector2Array(),
	"size" : Vector2(1.0,1.0),
	"standard_unit_px" : Vector2(32.0, 32.0),
	"button_texture" : Texture2D,
	"button_texture_frames" : Vector2(4,1),
	"button_texture_standard_unit" : Vector2(1.0, 1.0),
	"key_texture_large_full" : Texture2D,
	"key_texture_large_full_frames" : Vector2(10,10),
	"key_texture_large_full_standard_unit" : Vector2(0.5, 0.5),
	"key_texture_large_narrow" : Texture2D,
	"key_texture_large_narrow_frames" : Vector2(10,10),
	"key_texture_large_narrow_standard_unit" : Vector2(0.25, 0.5),
	"key_texture_small_full" : Texture2D,
	"key_texture_small_full_frames" : Vector2(10,10),
	"key_texture_small_full_standard_unit" : Vector2(0.25, 0.25)
}


#@export var key_name : String : set = _set_key_name
#@export var key : PackedVector2Array : set = _set_key 
#@export var shift : PackedVector2Array : set = _set_shift  
#@export var size : Vector2 : set = _set_size 
#@export var button_texture : Texture2D : set = _set_button_texture
#@export var key_texture_large_full : Texture2D : set = _set_key_texture_large_full
#@export var key_texture_large_narrow : Texture2D : set = _set_key_texture_large_narrow
#@export var key_texture_small_full : Texture2D : set = _set_key_texture_small_full



var key_args : Dictionary


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#print("--> Generating Default Key Settings")
	_set_default_key()
	print("TCKey instances started!")
	
	#_test_ready()
	pass # Replace with function body.

func _test_ready() -> void:
	print("--> Begin Testing...")
	var test_key_args = _create_test_key()
	set_key(test_key_args)
	pass
	
func _create_test_key() -> Dictionary:
	var test_key = default_key_args
	test_key["key_name"] = "Test Key!"
	return test_key

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
# Setting Functions

func _set_default_key() -> void:
	#print("Setting Default Key Textures")
	default_key_args["key"].append_array([Vector2(9, 3)])
	default_key_args["shift"].append_array([Vector2(6, 5)])
	
	var default_button_texture : Texture2D = load("res://gamefiles/keyboards/default/sprites/default_1.00u_key.png")
	var default_key_texture_large_full : Texture2D = load("res://gamefiles/keyboards/default/sprites/default_char_16_full.png")
	var default_key_texture_large_narrow : Texture2D = load("res://gamefiles/keyboards/default/sprites/default_char_16_half.png")
	var default_key_texture_small_full : Texture2D = load("res://gamefiles/keyboards/default/sprites/default_char_8_full.png")
	
	default_key_args["button_texture"] = default_button_texture
	default_key_args["key_texture_large_full"] = default_key_texture_large_full
	default_key_args["key_texture_large_narrow"] = default_key_texture_large_narrow
	default_key_args["key_texture_small_full"] = default_key_texture_small_full

	#print(default_key_args)
	return

func _set_key_args(new_args : Dictionary = default_key_args) -> void:
	print("New key_args received")
	print("Setting key_args to %s key" % [new_args["key_name"]])
	for arg in new_args:
		#print("Setting Key arg %s to \"%s\"" % [str(arg), str(new_args[arg])])
		key_args[arg] = new_args[arg]
	return
	
func _set_key_name(new_key_name : String = default_key_args["key_name"]) -> void:
	key_args["key_name"] = new_key_name
	return
	
func _set_key(new_key_char : PackedVector2Array = default_key_args["key"]) -> void:
	key_args["key"] = new_key_char
	return
	
func _set_shift(new_shift_char : PackedVector2Array = default_key_args["shift"]) -> void:
	key_args["shift"] = new_shift_char
	return
	
func _set_size(new_size_vector : Vector2 = default_key_args["size"]) -> void:
	key_args["size"] = new_size_vector
	return
	
func _set_button_texture(new_texture : Texture2D = default_key_args["button_texture"]) -> void:
	key_args["button_texture"] = new_texture
	return

func _set_key_texture_large_full(new_texture : Texture2D = default_key_args["key_texture_large_full"]) -> void:
	key_args["key_texture_large_full"] = new_texture
	return

func _set_key_texture_large_narrow(new_texture : Texture2D = default_key_args["key_texture_large_full"]) -> void:
	key_args["key_texture_large_full"] = new_texture
	return

func _set_key_texture_small_full(new_texture : Texture2D = default_key_args["key_texture_small_full"]) -> void:
	key_args["key_texture_small_full"] = new_texture
	return
	
##### Key Drawing #### (But distinctly not using the draw function which I forgot about lol

func _add_button_sprite() -> void:
	var button_margin = get_node("key_control/button_margins")
	
	var button_sprite = Sprite2D.new()
	button_margin.add_child(button_sprite)
	print("Added sprite to bounding rect")
	
	button_sprite.translate(Vector2(7,6)) 
	button_sprite.set_texture(key_args["button_texture"])
	button_sprite.hframes = key_args["button_texture_frames"].x
	button_sprite.vframes = key_args["button_texture_frames"].y
	button_sprite.frame = 0
	button_sprite.position = key_args["button_texture_standard_unit"] * key_args["standard_unit_px"] * Vector2(0.5, 0.5)
	print("Added button_sprite %s" % [key_args["button_texture"]])
	
func _add_char_sprites() -> void:
	var key_len = len(key_args["key"])
	var shift_len = len(key_args["shift"])
	var char_counter = Vector2(0,0)
	
	var key_bounding_rect = get_node("key_control/key_margins/key_bounding_rect")
	
	print("Establishing key_char bounding rect")
	key_bounding_rect.set_expand_mode(TextureRect.ExpandMode.EXPAND_FIT_WIDTH)
	
	for c in key_args["key"]:
		var key_sprite_box = get_node("key_control/key_margins/key_bounding_rect/key_shift_vbox/key_shift_hbox/key_vbox/key_hbox")
		var key_char_sprite = Sprite2D.new()
		key_sprite_box.add_child(key_char_sprite)
		
		if key_len + shift_len <= 1:
			key_char_sprite.texture = load("res://gamefiles/keyboards/default/sprites/default_char_16_full.png")
			key_char_sprite.position = key_args["key_texture_large_full_standard_unit"] \
				* key_args["standard_unit_px"] * Vector2(0.5, 0.5)
			key_char_sprite.position = key_char_sprite.position + char_counter * key_args["key_texture_large_full_standard_unit"] \
				* key_args["standard_unit_px"]
			key_char_sprite.hframes = key_args["key_texture_large_full_frames"].x
			key_char_sprite.vframes = key_args["key_texture_large_full_frames"].y					
			key_char_sprite.frame_coords = c
			
			char_counter.x += 1
			#print("full offset" + str(key_char_sprite.position))
		elif key_len + shift_len > 1:
			key_char_sprite.texture = load("res://gamefiles/keyboards/default/sprites/default_char_16_half.png")
			key_char_sprite.position = key_args["key_texture_large_narrow_standard_unit"] \
				* key_args["standard_unit_px"] * Vector2(0.5, 0.5)
			key_char_sprite.position = key_char_sprite.position + char_counter * key_args["key_texture_large_narrow_standard_unit"] \
				* key_args["standard_unit_px"]
			key_char_sprite.hframes = key_args["key_texture_large_narrow_frames"].x
			key_char_sprite.vframes = key_args["key_texture_large_narrow_frames"].y
			key_char_sprite.frame_coords = c
			#print("half offset" + str(key_char_sprite.position))
			
		char_counter.x += 1
		print("Added key_char_sprite %s" % [c])
		
		return
	
	for c in key_args["shift"]:
		var shift_sprite_box = get_node("key_control/key_margins/key_bounding_rect/key_shift_vbox/key_shift_hbox/shift_vbox/shift_hbox")
		var shift_char_sprite = Sprite2D.new()
		shift_sprite_box.add_child(shift_char_sprite)
		
		shift_char_sprite.texture = load("res://gamefiles/keyboards/default/sprites/default_char_8_full.png")
		shift_char_sprite.position = key_args["key_texture_small_full_standard_unit"] \
			* key_args["standard_unit_px"] * Vector2(0.5, 0.5)
		shift_char_sprite.position =  shift_char_sprite.position + char_counter * key_args["key_texture_small_full_standard_unit"] \
				* key_args["standard_unit_px"]
		shift_char_sprite.hframes = key_args["key_texture_small_full_frames"].x
		shift_char_sprite.vframes = key_args["key_texture_small_full_frames"].y
		#print(shift_char_sprite.position)

		shift_char_sprite.frame_coords = c
		
		char_counter.y += 1
		print("Added shift_char_sprite %s" % [c])

func _add_sprites() -> void:
	_add_button_sprite()
	_add_char_sprites()

# initializing function
func set_key(new_args: Dictionary) -> void:
	# key_args : Dictionary, The dictionary of arguments corresponding to the 
	#	 key attributes to be used in generating a new key. The argument keys
	# 	 correspond to the attributes listed above
	
	print("--> Creating new key: %s" % [str(new_args["key_name"])])
	_set_key_args(new_args)
	print(key_args)
	print("--> Adding key sprites:")
	_add_sprites()
	
	return
