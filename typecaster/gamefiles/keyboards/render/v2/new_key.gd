extends Node2D

var keyboard_configs
var default_keyboard_configs : Dictionary = {"keyboard_name" : "default", "key_array" : "res://gamefiles/keyboards/default/default_key_array.tscn"}

var keyboard_path = "res://gamefiles/keyboards/"
var keyboard_sprites_loader = "load_keyboard_sprites"
var loaded_textures : Array
var standard_key_unit = 32


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#test_ready()
	ready()
	
func test_ready() -> void:
	keyboard_configs = default_keyboard_configs
	loaded_textures = get_node(keyboard_sprites_loader).load_textures()
	print(loaded_textures)
	var test_key = { "char": "BACKSPACE", "disp_char": [66, 65, 67, 75], "shift": "", "disp_shift": [], "height": 1.0, "width": 2.0 }
	configure_key(test_key)

func ready() -> void:
	loaded_textures = get_node(keyboard_sprites_loader).load_textures()
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
################ Defined Methods ################
func configure_key(key_config: Dictionary, keyboard_name: String = default_keyboard_configs.keyboard_name) -> Node2D:
	# Intakes a dictionary containing the configuration settings for a TCKey
	# as well as the name of the keyboard customization to be used
	# The format for the input dict is currently:
	# { "char": "BACKSPACE", "disp_char": [66, 65, 67, 75], "shift": "", "disp_shift": [], "height": 1.0, "width": 2.0 },
	# { "char": "P", "disp_char": [112], "shift": "P", "disp_shift": [80], "height": 1.0, "width": 1.0 },
	# { "char": "HALF GAP", "disp_char": [], "shift": "", "disp_shift": [], "height": 1.0, "width": 0.5 }, # 1/2u Gap
	# The three examples above demonstrate the encoding of both key and gaps used to construct
	# the keyboard. ize_vector
	return
	# char: String, the name of the key used for reference
	# disp_char: Array[], the array of integers (for now) ranging from 32 to 131 which encode the locations
	# 	of the characters on the alphabet textures to be used when creating the display textures
	# shift: String, the name of the shift key used to referenc_name =e
	# disp_shift: Array, the array of integers which encode the frames on the alphabet texture sheet used for display
	# height: Float, the vertical height of the key in standard units, with 1u = 32px square, currently not implemented
	# width: Float, the horizontal height of the key in standard units, with 1u = 32px square
	#
	# 
	var key_char = key_config.char
	var key_disp_char = key_config.disp_char
	var key_shift = key_config.shift
	var key_disp_shift = key_config.disp_shift
	var key_height = key_config.height
	var key_width = key_config.width
	
	var char_textures = loaded_textures[0]
	var button_textures = loaded_textures[1]
	
	var applied_button_texture
	var applied_char_texture
	var button_size : Vector2
	
	var key_margin : Control = get_node("key_control/key_margin")
	var new_key : Node2D
	
	print("Generating %s key of width %s" % [key_char, key_width])
	
	for tex in button_textures:
		print("Checking Texture %s" % [tex.texture_name])
		if key_char.contains("gap"):
			print("Generating Gap Key")
			if tex.texture_name.contains(str(key_width)) && tex.texture_name.contains("gap"):
				print("Generating %s u Gap" % [key_width])
				applied_button_texture = tex
				button_size.y = standard_key_unit * key_height
				button_size.x = standard_key_unit * key_width
			else:
				pass
		elif !key_char.contains("gap"):
			print("Generating Key")
			if tex.texture_name.contains(str(key_width)) && tex.texture_name.contains("key"):
				print("Generating %su Key" % [key_width])
				applied_button_texture = tex
				button_size.y = standard_key_unit * key_height
				button_size.x = standard_key_unit * key_width
			else:
				pass
		else:
			pass
	
	
	var new_button : Sprite2D = Sprite2D.new()
	new_button.set_texture(applied_button_texture.texture)
	new_button.set_hframes(4)
	new_button.set_vframes(1)
	new_button.set_frame(0)
	key_margin.set_size(button_size)
	key_margin.reparent(new_button)
	
	return new_key
		
	#
