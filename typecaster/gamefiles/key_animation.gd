extends Control

#left off with the load key char sprites function
# pretty much set it up to spit out an array of the three character
# sprite sheets and segment them properly into frames.
# Next step is to load the specific sprite into the new_key() function

var keyboard_layout #replaced eventually with data file query, literally most of this stuff below
var keyboard_name = "default"

var key_char_sprites: Dictionary
var key_char_sprites_frames = {"hframes": 10, "vframes": 10}
var key_button_sprites: Array
var key_button_sprites_frames = {"hframes": 4, "vframes": 1}

var keyboard_path = "res://gamefiles/sprites/keyboards/"
var data_path = "res://gamefiles/data/"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# Preload primary assets
	# Need to protect from missing assets next
	keyboard_layout = get_node("res://gamefiles/data/keyboard_layout.gd")
	
	load_key_button_sprites()
	#load_key_char_sprites()
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
	
	
func load_key_char_sprites() -> void:
	var dir = DirAccess.open("%s%s" % [keyboard_path, keyboard_name])
	var key_char_sprites_list = []
	
	if dir:
		dir.list_dir_begin()
		var file_name = dir.get_next()
		while file_name != "":
			if dir.current_is_dir():
				#print("Found directory: " + file_name)
				pass
			else:
				if file_name.contains("char"):
					
					key_char_sprites_list.append(file_name)
				else:
					#print("Not a key" + file_name)
					pass
			file_name = dir.get_next()
	else:
		print("An error occurred when trying to access the path.")
	
	var key_char_sprites_8_full_sheet = load("%s%s/%s_char_8_full.png" % [keyboard_path,keyboard_name, keyboard_name])
	var key_char_sprites_16_half_sheet = load("%s%s/%s_char_16_half.png" % [keyboard_path,keyboard_name, keyboard_name])
	var key_char_sprites_16_full_sheet = load("%s%s/%s_char_16_full.png" % [keyboard_path,keyboard_name, keyboard_name])
	
	var key_char_sprites_8_full = Sprite2D.new()
	key_char_sprites_8_full.set_texture(key_char_sprites_8_full_sheet)
	key_char_sprites_8_full.set_hframes(key_char_sprites_frames.hframes)
	key_char_sprites_8_full.set_vframes(key_char_sprites_frames.vframes)
	
	var key_char_sprites_16_half = Sprite2D.new()
	key_char_sprites_16_half.set_texture(key_char_sprites_16_half_sheet)
	key_char_sprites_16_half.set_hframes(key_char_sprites_frames.hframes)
	key_char_sprites_16_half.set_vframes(key_char_sprites_frames.vframes)Sprite2D
	
	var key_char_sprites_16_full = Sprite2D.new()
	key_char_sprites_16_full.set_texture(key_char_sprites_16_full_sheet)
	key_char_sprites_16_full.set_hframes(key_char_sprites_frames.hframes)
	key_char_sprites_16_full.set_vframes(key_char_sprites_frames.vframes)
	
	key_char_sprites = {
		"%s_8_full" % [keyboard_name]: key_char_sprites_8_full,
		"%s_16_half" % [keyboard_name]: key_char_sprites_16_half,
		"%s_16_full" % [keyboard_name]: key_char_sprites_16_full
		}
	
func load_key_button_sprites():
		var button_sprite_list = get_button_sprite_list(keyboard_name)
		for s in button_sprite_list:
			print(s)
			var s_sprite = load("%s%s/%s" % [keyboard_path, keyboard_name, s])
			
			key_button_sprites.append({"file_name": s, "file_load": s_sprite})
	
func get_button_sprite_list(keyboard_name) -> Array:
	var button_sprite_list: Array = []
	
	var dir = DirAccess.open("res://gamefiles/sprites/keyboards/%s" % keyboard_name)
	
	if dir:
		dir.list_dir_begin()
		var file_name = dir.get_next()
		while file_name != "":
			if dir.current_is_dir():
				#print("Found directory: " + file_name)
				pass
			else:
				if file_name.contains("key"):
					if file_name.contains("import"):
						pass
					else:
						button_sprite_list.append(file_name)
				else:
					#print("Not a key" + file_name)
					pass
			file_name = dir.get_next()
	else:
		print("An error occurred when trying to access the path.")
	
	return button_sprite_list
	
func new_key(key_dict: Dictionary, keyboard_name: String):
	var key_char = key_dict.char
	var key_disp_char = key_dict.disp_char
	var key_shift = key_dict.shift
	var key_disp_shift = key_dict.disp_shift
	var key_height = key_dict.height
	var key_width = key_dict.width
	
	var key_button_sprite: Array
	
	for s in key_button_sprites:
		if s.file_name.contains(var_to_str(key_width)):
			key_button_sprite.append(s)
			
	print(key_button_sprite)
	
	var key_char_sprites: Array
	
	for char in key_disp_char:
		pass
	
	
