class_name TCKey
extends Control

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
	"button_texture" : "res://gamefiles/keyboards/default/sprites/default_2.00u_key.png",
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


var key_args : Dictionary


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#print("--> Generating Default Key Settings")
	_set_default_key()
	print("TCKey instances started!")
	
	_test_ready()
	pass # Replace with function body.

func _test_ready() -> void:
	print("--> Begin Testing...")
	var test_key_args : Dictionary = _create_test_key()
	set_key(test_key_args)
	pass
	
func _create_test_key() -> Dictionary:
	var test_key : Dictionary = default_key_args.duplicate(true)
	test_key["key_name"] = "Test Key!"
	return test_key

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
# Setting Functions

func _set_default_key() -> void:
	#print("Setting Default Key Textures")
	default_key_args["key"].append_array([Vector2(5, 4)])
	default_key_args["shift"].append_array([Vector2(6, 5)])

	#print(default_key_args)
	return

func _set_key_args(new_args : Dictionary = default_key_args) -> void:
	print("Updating key_args")
	print("Setting key_args to %s key" % [new_args["key_name"]])
	for arg : String in new_args:
		#print("Setting Key arg %s to \"%s\"" % [str(arg), str(new_args[arg])])
		key_args[arg] = new_args[arg]
	return
	
func _set_key_name(new_key_name : String = default_key_args["key_name"]) -> void:
	key_args["key_name"] = new_key_name
	return
	
func _set_key_char(new_key_char : PackedVector2Array = default_key_args["key"]) -> void:
	key_args["key"] = new_key_char
	return
	
func _set_shift(new_shift_char : PackedVector2Array = default_key_args["shift"]) -> void:
	key_args["shift"] = new_shift_char
	return
	
func _set_key_size(new_size_vector : Vector2 = default_key_args["size"]) -> void:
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

func _add_button_textures() -> void:
	var key_button : TextureButton = get_node("global_margin/button_margins/key button")
	var button_texture_atlas : Texture2D = load(key_args["button_texture"])
	var position_vector : Vector2 = Vector2(0,0)
	var size_vector : Vector2 = key_args["button_texture_standard_unit"] * key_args["standard_unit_px"]
	var button_frame_rect : Rect2 = Rect2(position_vector, size_vector)
	
	var button_frames : AtlasTexture = AtlasTexture.new()
	button_frames.atlas = button_texture_atlas
	button_frames.region = button_frame_rect
	button_frames.filter_clip = false
	
	key_button.set_stretch_mode(TextureButton.STRETCH_KEEP_ASPECT_CENTERED)
	key_button.set_texture_normal(button_frames)
	
	self.set_custom_minimum_size(size_vector)
	
	# Plan for iterating through the animation frames on button press
	#for frame_columns in key_args["button_texture_frames"].x:
	#	for frame_rows in key_args["button_tecture_frames"].y:
			
	print("Added button_sprite %s" % [key_args["button_texture"]])	
	
func _add_char_textures() -> void:
	var key_len : int = len(key_args["key"])
	var shift_len : int = len(key_args["shift"])
	var char_counter : Vector2 = Vector2(1,1)
	
	var key_char_frame_vector : Vector2
	var size_vector : Vector2
	
	for c : Vector2 in key_args["key"]:
		var key_char_box : HBoxContainer = get_node("global_margin/key_margins/key_hbox/key_char_vbox/key_char_hbox")
		var key_char_tex_rect : TextureRect = TextureRect.new()
		key_char_box.add_child(key_char_tex_rect)
		key_char_tex_rect.stretch_mode = TextureRect.STRETCH_KEEP
		
		if key_len + shift_len <= 1:
			print("Generating single character key")
			var key_char_atlas : Texture2D = load(key_args["key_texture_large_full"])
			size_vector = key_args["key_texture_large_full_standard_unit"] \
				* key_args["standard_unit_px"]
			key_char_frame_vector = c * size_vector
			
			
			var key_char_frame_rect : Rect2 = Rect2(key_char_frame_vector, size_vector)
			
			var key_char_display_frame : AtlasTexture = AtlasTexture.new()
			
			key_char_display_frame.atlas = key_char_atlas
			key_char_display_frame.region = key_char_frame_rect
			key_char_display_frame.filter_clip = false
			
			key_char_tex_rect.texture = key_char_display_frame
			
			char_counter.x += 1
			#print("full offset" + str(key_char_sprite.position))
		elif key_len + shift_len > 1:
			print("Generating multi-character key")
			var key_char_atlas : Texture2D = load(key_args["key_texture_large_narrow"])
			size_vector = key_args["key_texture_large_narrow_standard_unit"] \
				* key_args["standard_unit_px"]
			key_char_frame_vector = c * size_vector
			
			var key_char_frame_rect : Rect2 = Rect2(key_char_frame_vector, size_vector)
			
			var key_char_display_frame : AtlasTexture = AtlasTexture.new()
			
			key_char_display_frame.atlas = key_char_atlas
			key_char_display_frame.region = key_char_frame_rect
			key_char_display_frame.filter_clip = false
			
			key_char_tex_rect.texture = key_char_display_frame
			
			char_counter.x += 1
		print("Added key character %s" % [c])
		
	
func _add_shift_textures() -> void:
	var key_len : int = len(key_args["key"])
	var shift_len : int = len(key_args["shift"])
	var char_counter : Vector2 = Vector2(1,1)
	
	var key_char_frame_vector : Vector2
	var size_vector : Vector2
	
	for c : Vector2 in key_args["shift"]:
		var key_char_box : HBoxContainer = get_node("global_margin/key_margins/key_hbox/key_shift_vbox/key_shift_hbox")
		var key_char_tex_rect : TextureRect = TextureRect.new()
		key_char_box.add_child(key_char_tex_rect)
		key_char_tex_rect.stretch_mode = TextureRect.STRETCH_KEEP
		
		if key_len + shift_len <= 1:
			print("Generating single character shift")
			var key_char_atlas : Texture2D = load(key_args["key_texture_small_full"])
			size_vector = key_args["key_texture_small_full_standard_unit"] \
				* key_args["standard_unit_px"]
			key_char_frame_vector = c * size_vector
			
			
			var key_char_frame_rect : Rect2 = Rect2(key_char_frame_vector, size_vector)
			
			var key_char_display_frame : AtlasTexture = AtlasTexture.new()
			
			key_char_display_frame.atlas = key_char_atlas
			key_char_display_frame.region = key_char_frame_rect
			key_char_display_frame.filter_clip = false
			
			key_char_tex_rect.texture = key_char_display_frame
			
			char_counter.x += 1
			#print("full offset" + str(key_char_sprite.position))
		elif key_len + shift_len > 1:
			print("Generating multi-character shift")
			var key_char_atlas : Texture2D = load(key_args["key_texture_small_full"])
			size_vector = key_args["key_texture_small_full_standard_unit"] \
				* key_args["standard_unit_px"]
			key_char_frame_vector = c * size_vector
			
			var key_char_frame_rect : Rect2 = Rect2(key_char_frame_vector, size_vector)
			
			var key_char_display_frame : AtlasTexture = AtlasTexture.new()
			
			key_char_display_frame.atlas = key_char_atlas
			key_char_display_frame.region = key_char_frame_rect
			key_char_display_frame.filter_clip = false
			
			key_char_tex_rect.texture = key_char_display_frame
			
			char_counter.x += 1
		print("Added shfit character %s" % [c])
	return
	
func _add_key_textures () -> void:
	_add_char_textures()
	_add_shift_textures()
	return

func _add_sprites() -> void:
	_add_button_textures()
	_add_key_textures()

# initializing function
func set_key(new_args: Dictionary = default_key_args) -> void:
	# key_args : Dictionary, The dictionary of arguments corresponding to the 
	#	 key attributes to be used in generating a new key. The argument keys
	# 	 correspond to the attributes listed above
	
	print("--> Creating new key: %s" % [str(new_args["key_name"])])
	_set_key_args(new_args)
	print(key_args)
	print("--> Adding key sprites:")
	_add_sprites()
	
	return
