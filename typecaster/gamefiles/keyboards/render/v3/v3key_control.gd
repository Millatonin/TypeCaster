extends Control

var keyboard_path = "res://gamefiles/keyboards/"
var default_keyboard = "defualt"
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func configure_key(key_config: Dictionary, keyboard_name: String = default_keyboard) -> void:
	# Intakes a dictionary containing the configuration settings for a TCKey
	# as well as the name of the keyboard customization to be used
	# The format for the input dict is currently:
	# { "char": "BACKSPACE", "disp_char": [66, 65, 67, 75], "shift": "", "disp_shift": [], "height": 1.0, "width": 2.0 },
	# { "char": "P", "disp_char": [112], "shift": "P", "disp_shift": [80], "height": 1.0, "width": 1.0 },
	# { "char": "HALF GAP", "disp_char": [], "shift": "", "disp_shift": [], "height": 1.0, "width": 0.5 }, # 1/2u Gap
	# The three examples above demonstrate the encoding of both key and gaps used to construct
	# the keyboard. 
	# char: String, the name of the key used for reference
	# disp_char: Array[], the array of integers (for now) ranging from 32 to 131 which encode the locations
	# 	of the characters on the alphabet sprites to be used when creating the display textures
	# shift: String, the name of the shift key used to reference
	# disp_shift: Array, the array of integers which encode the frames on the alphabet sprite sheet used for display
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
	Sprite2D
	var new_key : Sprite2D = Sprite2D.new()
	new_key.set_hframes(4)
	new_key.set_vframes(1)
	new_key.set_texture()
	
	
	
	
