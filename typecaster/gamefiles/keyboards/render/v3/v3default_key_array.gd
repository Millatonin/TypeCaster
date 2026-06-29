extends Node
# Script containing the encoding of the standard 104 key keyboard
# Keyboard represented as an array titled keyboard_array which contains
# entries in the format:
# { "char": str, "disp_char": [x,...,z], 
#	"shift": str, "disp_shift": [a,...,z], "height": 1.0, "width": int }
# These dictionaries correspond to individual keys on the keyboard
# ordered left to right and top to bottom. The key:value pairs are:
# char: the unmodified characters associated with the key which can
# 	be either single characters like W or several characters like ESCAPE.
# 	Define the ordered keyboard layout as an array of dictionaries
# disp_char: an array of integers where each entry is a ascii* character code
# 	corresponding to the characters used in assembling the key's display sprite
#	i.e. the ESCAPE key has disp_char that spells out E, S, C rather than the 
#	entire word or phrase. 
#	* the ascii codes are standard until the final five entries (127-131) which are pixel
#		maps of the arrow keys and an extra custom chracter. The order is:
#		Down Up Left Right Custom for some reason
# shift_char: similar to char but represents the key as modified by the shift key. ie "@"
# disp_shift: similar to char but for the mofied key
# width: a twp-tuple of two floats represnting the height and width of the
#	key as a multiplier of the standard 1u (one unit) measurements.

var keyboard_path = "res://gamefiles/keyboards/"
var default_keyboard_name = "default"

# The keyboard array is imported from 
var keyboard_array = [
	#ROW 1
	[
	{ "char": "ESCAPE", "disp_char": [69, 83, 67], "shift": "", "disp_shift": [], "height": 1.0, "width": 1.0 },
	{ "char": "FULL GAP", "disp_char": [], "shift": "", "disp_shift": [], "height": 1.0, "width": 1.0 }, # 1u Gap
	{ "char": "F1", "disp_char": [70, 49], "shift": "", "disp_shift": [], "height": 1.0, "width": 1.0 },
	{ "char": "F2", "disp_char": [70, 50], "shift": "", "disp_shift": [], "height": 1.0, "width": 1.0 },
	{ "char": "F3", "disp_char": [70, 51], "shift": "", "disp_shift": [], "height": 1.0, "width": 1.0 },
	{ "char": "F4", "disp_char": [70, 52], "shift": "", "disp_shift": [], "height": 1.0, "width": 1.0 },
	{ "char": "HALF GAP", "disp_char": [], "shift": "", "disp_shift": [], "height": 1.0, "width": 0.5 }, # 1/2u Gap
	{ "char": "F5", "disp_char": [70, 53], "shift": "", "disp_shift": [], "height": 1.0, "width": 1.0 },
	{ "char": "F6", "disp_char": [70, 54], "shift": "", "disp_shift": [], "height": 1.0, "width": 1.0 },
	{ "char": "F7", "disp_char": [70, 55], "shift": "", "disp_shift": [], "height": 1.0, "width": 1.0 },
	{ "char": "F8", "disp_char": [70, 56], "shift": "", "disp_shift": [], "height": 1.0, "width": 1.0 },
	{ "char": "HALF GAP", "disp_char": [], "shift": "", "disp_shift": [], "height": 1.0, "width": 0.5 }, # 1/2u Gap
	{ "char": "F9", "disp_char": [70, 57], "shift": "", "disp_shift": [], "height": 1.0, "width": 1.0 },
	{ "char": "F10", "disp_char": [70, 48], "shift": "", "disp_shift": [], "height": 1.0, "width": 1.0 },
	{ "char": "F11", "disp_char": [70, 49], "shift": "", "disp_shift": [], "height": 1.0, "width": 1.0 },
	{ "char": "F12", "disp_char": [70, 50], "shift": "", "disp_shift": [], "height": 1.0, "width": 1.0 },
	{ "char": "HALF GAP", "disp_char": [], "shift": "", "disp_shift": [], "height": 1.0, "width": 0.5 }, # 1/2u Gap
	{ "char": "PRINT SCREEN", "disp_char": [80, 82, 78, 84], "shift": "", "disp_shift": [], "height": 1.0, "width": 1.0 },
	{ "char": "SCROLL LOCK", "disp_char": [83, 67, 82, 76], "shift": "", "disp_shift": [], "height": 1.0, "width": 1.0 },
	{ "char": "PAUSE BREAK", "disp_char": [80, 65, 85], "shift": "", "disp_shift": [], "height": 1.0, "width": 1.0 },
	{ "char": "HALF GAP", "disp_char": [], "shift": "", "disp_shift": [], "height": 1.0, "width": 0.5 }, # 1/2u Gap
	{ "char": "FULL GAP", "disp_char": [], "shift": "", "disp_shift": [], "height": 1.0, "width": 1.0 }, # 1u Gap
	{ "char": "FULL GAP", "disp_char": [], "shift": "", "disp_shift": [], "height": 1.0, "width": 1.0 }, # 1u Gap
	{ "char": "FULL GAP", "disp_char": [], "shift": "", "disp_shift": [], "height": 1.0, "width": 1.0 }, # 1u Gap
	{ "char": "FULL GAP", "disp_char": [], "shift": "", "disp_shift": [], "height": 1.0, "width": 1.0 }], # 1u Gap
	#ROW 2
	[
	{ "char": "`", "disp_char": [96], "shift": "~", "disp_shift": [126], "height": 1.0, "width": 1.0 },
	{ "char": "1", "disp_char": [49], "shift": "!", "disp_shift": [33], "height": 1.0, "width": 1.0 },
	{ "char": "2", "disp_char": [50], "shift": "@", "disp_shift": [64], "height": 1.0, "width": 1.0 },
	{ "char": "3", "disp_char": [51], "shift": "#", "disp_shift": [35], "height": 1.0, "width": 1.0 },
	{ "char": "4", "disp_char": [52], "shift": "$", "disp_shift": [36], "height": 1.0, "width": 1.0 },
	{ "char": "5", "disp_char": [53], "shift": "%", "disp_shift": [37], "height": 1.0, "width": 1.0 },
	{ "char": "6", "disp_char": [54], "shift": "^", "disp_shift": [94], "height": 1.0, "width": 1.0 },
	{ "char": "7", "disp_char": [55], "shift": "&", "disp_shift": [38], "height": 1.0, "width": 1.0 },
	{ "char": "8", "disp_char": [56], "shift": "*", "disp_shift": [42], "height": 1.0, "width": 1.0 },
	{ "char": "9", "disp_char": [57], "shift": "(", "disp_shift": [40], "height": 1.0, "width": 1.0 },
	{ "char": "0", "disp_char": [48], "shift": ")", "disp_shift": [41], "height": 1.0, "width": 1.0 },
	{ "char": "-", "disp_char": [45], "shift": "_", "disp_shift": [95], "height": 1.0, "width": 1.0 },
	{ "char": "=", "disp_char": [61], "shift": "+", "disp_shift": [43], "height": 1.0, "width": 1.0 },
	{ "char": "BACKSPACE", "disp_char": [66, 65, 67, 75], "shift": "", "disp_shift": [], "height": 1.0, "width": 2.0 },
	{ "char": "HALF GAP", "disp_char": [], "shift": "", "disp_shift": [], "height": 1.0, "width": 0.5 }, # 1/2u Gap
	{ "char": "INSERT", "disp_char": [73, 78, 83], "shift": "", "disp_shift": [], "height": 1.0, "width": 1.0 },
	{ "char": "HOME", "disp_char": [72, 79, 77, 69], "shift": "", "disp_shift": [], "height": 1.0, "width": 1.0 },
	{ "char": "PAGE UP", "disp_char": [80, 71, 128], "shift": "", "disp_shift": [], "height": 1.0, "width": 1.0 },
	{ "char": "HALF GAP", "disp_char": [], "shift": "", "disp_shift": [], "height": 1.0, "width": 0.5 }, # 1/2u Gap
	{ "char": "NUM LOCK", "disp_char": [78, 85, 13], "shift": "", "disp_shift": [], "height": 1.0, "width": 1.0 },
	{ "char": "NUMPAD /", "disp_char": [47], "shift": "", "disp_shift": [], "height": 1.0, "width": 1.0 },
	{ "char": "NUMPAD *", "disp_char": [42], "shift": "", "disp_shift": [], "height": 1.0, "width": 1.0 },
	{ "char": "NUMPAD -", "disp_char": [45], "shift": "", "disp_shift": [], "height": 1.0, "width": 1.0 }],
	#ROW 3
	[
	{ "char": "TAB", "disp_char": [84, 65, 66], "shift": "", "disp_shift": [], "height": 1.0, "width": 1.5 },
	{ "char": "Q", "disp_char": [113], "shift": "Q", "disp_shift": [81], "height": 1.0, "width": 1.0 },
	{ "char": "W", "disp_char": [119], "shift": "W", "disp_shift": [87], "height": 1.0, "width": 1.0 },
	{ "char": "E", "disp_char": [101], "shift": "E", "disp_shift": [69], "height": 1.0, "width": 1.0 },
	{ "char": "R", "disp_char": [114], "shift": "R", "disp_shift": [82], "height": 1.0, "width": 1.0 },
	{ "char": "T", "disp_char": [116], "shift": "T", "disp_shift": [84], "height": 1.0, "width": 1.0 },
	{ "char": "Y", "disp_char": [121], "shift": "Y", "disp_shift": [89], "height": 1.0, "width": 1.0 },
	{ "char": "U", "disp_char": [117], "shift": "U", "disp_shift": [85], "height": 1.0, "width": 1.0 },
	{ "char": "I", "disp_char": [105], "shift": "I", "disp_shift": [73], "height": 1.0, "width": 1.0 },
	{ "char": "O", "disp_char": [111], "shift": "O", "disp_shift": [79], "height": 1.0, "width": 1.0 },
	{ "char": "P", "disp_char": [112], "shift": "P", "disp_shift": [80], "height": 1.0, "width": 1.0 },
	{ "char": "[", "disp_char": [91], "shift": "{", "disp_shift": [123], "height": 1.0, "width": 1.0 },
	{ "char": "]", "disp_char": [93], "shift": "}", "disp_shift": [125], "height": 1.0, "width": 1.0 },
	{ "char": "\\", "disp_char": [92], "shift": "|", "disp_shift": [124], "height": 1.0, "width": 1.0 },
	{ "char": "HALF GAP", "disp_char": [], "shift": "", "disp_shift": [], "height": 1.0, "width": 0.5 }, # 1/2u Gap
	{ "char": "DELETE", "disp_char": [68, 69, 76], "shift": "", "disp_shift": [], "height": 1.0, "width": 1.0 },
	{ "char": "END", "disp_char": [69, 78, 68], "shift": "", "disp_shift": [], "height": 1.0, "width": 1.0 },
	{ "char": "PAGE DOWN", "disp_char": [80, 71, 127], "shift": "", "disp_shift": [], "height": 1.0, "width": 1.0 },
	{ "char": "HALF GAP", "disp_char": [], "shift": "", "disp_shift": [], "height": 1.0, "width": 0.5 }, # 1/2u Gap
	{ "char": "NUMPAD 7", "disp_char": [55], "shift": "NUMPAD HOME", "disp_shift": [72, 77], "height": 1.0, "width": 1.0 },
	{ "char": "NUMPAD 8", "disp_char": [56], "shift": "NUMPAD ARROW UP", "disp_shift": [128], "height": 1.0, "width": 1.0 },
	{ "char": "NUMPAD 9", "disp_char": [57], "shift": "NUMPAD PAGE UP", "disp_shift": [80, 85], "height": 1.0, "width": 1.0 },
	{ "char": "NUMPAD +", "disp_char": [43], "shift": "", "disp_shift": [], "height": 1.0, "width": 1.0 }],
	#ROW 4
	[
	{ "char": "CAPS LOCK", "disp_char": [67, 65, 80, 83], "shift": "", "disp_shift": [], "height": 1.0, "width": 1.75 },
	{ "char": "A", "disp_char": [97], "shift": "A", "disp_shift": [65], "height": 1.0, "width": 1.0 },
	{ "char": "S", "disp_char": [115], "shift": "S", "disp_shift": [83], "height": 1.0, "width": 1.0 },
	{ "char": "D", "disp_char": [100], "shift": "D", "disp_shift": [68], "height": 1.0, "width": 1.0 },
	{ "char": "F", "disp_char": [102], "shift": "F", "disp_shift": [70], "height": 1.0, "width": 1.0 },
	{ "char": "G", "disp_char": [103], "shift": "G", "disp_shift": [71], "height": 1.0, "width": 1.0 },
	{ "char": "H", "disp_char": [104], "shift": "H", "disp_shift": [72], "height": 1.0, "width": 1.0 },
	{ "char": "J", "disp_char": [106], "shift": "J", "disp_shift": [74], "height": 1.0, "width": 1.0 },
	{ "char": "K", "disp_char": [107], "shift": "K", "disp_shift": [75], "height": 1.0, "width": 1.0 },
	{ "char": "L", "disp_char": [108], "shift": "L", "disp_shift": [76], "height": 1.0, "width": 1.0 },
	{ "char": ";", "disp_char": [59], "shift": ":", "disp_shift": [58], "height": 1.0, "width": 1.0 },
	{ "char": "'", "disp_char": [39], "shift": "\"", "disp_shift": [34], "height": 1.0, "width": 1.0 },
	{ "char": "ENTER", "disp_char": [69, 78, 84, 69, 18], "shift": "", "disp_shift": [], "height": 1.0, "width": 2.25 },
	{ "char": "HALF GAP", "disp_char": [], "shift": "", "disp_shift": [], "height": 1.0, "width": 0.5 }, # 1/2u Gap
	{ "char": "FULL GAP", "disp_char": [], "shift": "", "disp_shift": [], "height": 1.0, "width": 1.0 }, # 1u Gap
	{ "char": "FULL GAP", "disp_char": [], "shift": "", "disp_shift": [], "height": 1.0, "width": 1.0 }, # 1u Gap
	{ "char": "FULL GAP", "disp_char": [], "shift": "", "disp_shift": [], "height": 1.0, "width": 1.0 }, # 1u Gap
	{ "char": "HALF GAP", "disp_char": [], "shift": "", "disp_shift": [], "height": 1.0, "width": 0.5 }, # 1/2u Gap
	{ "char": "NUMPAD 4", "disp_char": [52], "shift": "NUMPAD LEFT ARROW", "disp_shift": [129], "height": 1.0, "width": 1.0 },
	{ "char": "NUMPAD 5", "disp_char": [53], "shift": "", "disp_shift": [], "height": 1.0, "width": 1.0 },
	{ "char": "NUMPAD 6", "disp_char": [54], "shift": "NUMPAD RIGHT ARROW", "disp_shift": [130], "height": 1.0, "width": 1.0 },
	{ "char": "FULL GAP", "disp_char": [], "shift": "", "disp_shift": [], "height": 1.0, "width": 1.0 }], # 1u Gap,
	# ROW 5
	[
	{ "char": "LEFT SHIFT", "disp_char": [76, 69, 70, 84], "shift": "", "disp_shift": [], "height": 1.0, "width": 2.25 },
	{ "char": "Z", "disp_char": [122], "shift": "Z", "disp_shift": [90], "height": 1.0, "width": 1.0 },
	{ "char": "X", "disp_char": [120], "shift": "X", "disp_shift": [88], "height": 1.0, "width": 1.0 },
	{ "char": "C", "disp_char": [99], "shift": "C", "disp_shift": [67], "height": 1.0, "width": 1.0 },
	{ "char": "V", "disp_char": [118], "shift": "V", "disp_shift": [86], "height": 1.0, "width": 1.0 },
	{ "char": "B", "disp_char": [98], "shift": "B", "disp_shift": [66], "height": 1.0, "width": 1.0 },
	{ "char": "N", "disp_char": [110], "shift": "N", "disp_shift": [78], "height": 1.0, "width": 1.0 },
	{ "char": "M", "disp_char": [109], "shift": "M", "disp_shift": [77], "height": 1.0, "width": 1.0 },
	{ "char": ",", "disp_char": [44], "shift": "<", "disp_shift": [60], "height": 1.0, "width": 1.0 },
	{ "char": ".", "disp_char": [46], "shift": ">", "disp_shift": [62], "height": 1.0, "width": 1.0 },
	{ "char": "/", "disp_char": [47], "shift": "?", "disp_shift": [63], "height": 1.0, "width": 1.0 },
	{ "char": "RIGHT SHIFT", "disp_char": [83, 72, 73, 70, 84], "shift": "", "disp_shift": [], "height": 1.0, "width": 2.25 },
	{ "char": "HALF GAP", "disp_char": [], "shift": "", "disp_shift": [], "height": 1.0, "width": 0.5 }, # 1/2u Gap
	{ "char": "FULL GAP", "disp_char": [], "shift": "", "disp_shift": [], "height": 1.0, "width": 1.0 }, # 1u Gap
	{ "char": "ARROW UP", "disp_char": [128], "shift": "", "disp_shift": [], "height": 1.0, "width": 1.0 },
	{ "char": "FULL GAP", "disp_char": [], "shift": "", "disp_shift": [], "height": 1.0, "width": 1.0 }, # 1u Gap
	{ "char": "HALF GAP", "disp_char": [], "shift": "", "disp_shift": [], "height": 1.0, "width": 0.5 }, # 1/2u Gap
	{ "char": "NUMPAD 1", "disp_char": [49], "shift": "NUMPAD END", "disp_shift": [69], "height": 1.0, "width": 1.0 },
	{ "char": "NUMPAD 2", "disp_char": [50], "shift": "NUMPAD DOWN", "disp_shift": [127], "height": 1.0, "width": 1.0 },
	{ "char": "NUMPAD 3", "disp_char": [51], "shift": "NUMPAD PAGE DOWN", "disp_shift": [80, 68], "height": 1.0, "width": 1.0 },
	{ "char": "NUMPAD ENTER", "disp_char": [69, 78, 84], "shift": "", "disp_shift": [], "height": 1.0, "width": 1.0 }],
	#ROW 6
	[
	{ "char": "LEFT CTRL", "disp_char": [67, 84, 82, 76], "shift": "", "disp_shift": [], "height": 1.0, "width": 1.25 },
	{ "char": "WIN", "disp_char": [87, 73, 78], "shift": "", "disp_shift": [], "height": 1.0, "width": 1.25 },
	{ "char": "LEFT ALT", "disp_char": [65, 76, 84], "shift": "", "disp_shift": [], "height": 1.0, "width": 1.25 },
	{ "char": "SPACE", "disp_char": [83, 80, 65, 67, 69], "shift": "", "disp_shift": [], "height": 1.0, "width": 6.25 },
	{ "char": "RIGHT ALT", "disp_char": [65, 76, 84], "shift": "", "disp_shift": [], "height": 1.0, "width": 1.25 },
	{ "char": "FN", "disp_char": [70, 78], "shift": "", "disp_shift": [], "height": 1.0, "width": 1.25 },
	{ "char": "MENU", "disp_char": [77, 69, 78, 85], "shift": "", "disp_shift": [], "height": 1.0, "width": 1.25 },
	{ "char": "RIGHT CTRL", "disp_char": [67, 84, 82, 76], "shift": "", "disp_shift": [], "height": 1.0, "width": 1.25 },
	{ "char": "HALF GAP", "disp_char": [], "shift": "", "disp_shift": [], "height": 1.0, "width": 0.5 }, # 1/2u Gap
	{ "char": "ARROW LEFT", "disp_char": [129], "shift": "", "disp_shift": [], "height": 1.0, "width": 1.0 },
	{ "char": "ARROW DOWN", "disp_char": [128], "shift": "", "disp_shift": [], "height": 1.0, "width": 1.0 },
	{ "char": "ARROW RIGHT", "disp_char": [130], "shift": "", "disp_shift": [], "height": 1.0, "width": 1.0 },
	{ "char": "HALF GAP", "disp_char": [], "shift": "", "disp_shift": [], "height": 1.0, "width": 0.5 }, # 1/2u Gap
	{ "char": "NUMPAD 0", "disp_char": [48], "shift": "", "disp_shift": [], "height": 1.0, "width": 2.0 },
	{ "char": "NUMPAD .", "disp_char": [46], "shift": "NUMPAD DELETE", "disp_shift": [68, 69, 76], "height": 1.0, "width": 1.0 },
	{ "char": "FULL GAP", "disp_char": [], "shift": "", "disp_shift": [], "height": 1.0, "width": 1.0 }] # 1u Gap
]

var keyboard_configs = {"keyboard_name" : "default", "keyboard_array" : keyboard_array}

func _ready():
	# Displays the printed representation of the keyboard_layout array
	pass

func keyboard(keyboard_dict: Dictionary = keyboard_configs) -> Dictionary:
	return import_keyboard_config(keyboard_dict)
	
func import_keyboard_config(keyboard_dict: Dictionary = default_keyboard_name) -> Dictionary:
	return keyboard_dict

func key_sprite_codes() -> Array:
	# generates the extended ascii code used to map the alphabet sprites to their corresponding 
	# data tag. The only deviation from the ascii code is that entries 127 to 131 have been
	# replaced with DOWN UP LEFT RIGHT CUSTOM in that order as they appear on the alphabet sprite
	# map
	var ascii_data = []
	
	# Start from ASCII 32 (space) to 126 (tilde ~)
	for code in range(32, 130):
		if code <= 126:
			var entry = {
				"char": String.chr(code),  # Convert ASCII code to character
				"id": code                  # ASCII code itself as id
			}
			ascii_data.append(entry)
			
	var arrow_keys = [{"char" : "ARROW DOWN", "id": 127}, 
	{"char" : "ARROW UP", "id": 128},
	{"char" : "ARROW LEFT", "id": 129},
	{"char" : "ARROW RIGHT", "id": 130}]
	for a in arrow_keys:
		ascii_data.append(a)
		
	return ascii_data

	# Print the array for verification
	#for item in ascii_data:
	#	print(item)
	
func sprite_code_to_char(chars: Array, sprite_code_array: Array) -> String:
	# Take in a search array of integer sprite codes and maps them onto 
	# their corresponding string so that the code array can be read

	var char_string = ""
	var char_array = sprite_code_array
	
	for c in chars:
		for sc in char_array:
			if c == sc.id:
				char_string += sc.char
			else:
				pass
				
	return char_string
	
	
func show_keyboard(args: Array = []) -> Array:
	# generates the output print for display of the keyboard array
	# returns an array of printable string tuples that will represent each
	# key as it appears in the layout array.
	# args: v - verbose: prints during generation for debugging
	#		
	var sprite_code_data = key_sprite_codes()
	var full_repr: Array
	var key_array = keyboard_array
	
	for key_info in key_array:
		# parse the entries in the keyboard array into their variuos parts for display
		print(key_info)
		var key = key_info.char
		var key_disp = sprite_code_to_char(key_info.disp_char, sprite_code_data)
		var key_code = key_info.disp_char
		var shift = key_info.shift
		var shift_disp = sprite_code_to_char(key_info.disp_shift, sprite_code_data)
		var shift_code = key_info.disp_shift
		
		# Combine into single printable string
		var display_string = "Key: %s, Display: %s, Code: %s
		Shf: %s, Display: %s, Code: %s 
		Width: %.2fu, Height: %.2fu"
		var display_values = [key, key_disp, key_code, shift, 
			shift_disp, shift_code, key_info.width, key_info.height]
		
		full_repr.append(display_string % display_values)
		
		# process additional args
		for arg in args:
			if arg.to_lower() == "v": 
				print(display_string % display_values)
			else:
				pass
				
	return full_repr
