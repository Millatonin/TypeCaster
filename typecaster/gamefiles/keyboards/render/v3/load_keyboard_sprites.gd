extends Node2D

var default_keyboard_configs : Dictionary = {"keyboard_name" : "default"}
var keyboard_path = "res://gamefiles/keyboards"
var loaded_textures : Array

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#Load default textures without arguments, passed argument is the 
	# name of the custome keyboard layout as a String
	#loaded_textures = load_textures()
	# This is also where the keyboard background sprite will be loaded too
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
	
################ Defined Methods ################
func load_key_textures(keyboard_configs : Dictionary = default_keyboard_configs) -> Array:
	var keyboard_name = keyboard_configs.keyboard_name
	var textures_array : Array[Array]
	
	var char_textures: Array[Dictionary]
	var button_textures: Array[Dictionary]
	
	var sprites_path = keyboard_path + "/" + keyboard_name + "/sprites"
	
	var dir = DirAccess.open(sprites_path)
	
	if dir:
		dir.list_dir_begin()
		var texture_name = dir.get_next()
		#print("Attempting to load %s" % [texture_name])
		while texture_name != "":
			if !dir.current_is_dir():
				if !texture_name.contains("import"):
					if texture_name.contains("key"):
						var imported_texture : Texture2D = load("%s/%s" % [sprites_path, texture_name])
						button_textures.append({"texture_name" : texture_name, "texture" : imported_texture})
						#print("Loaded Button from: %s" % [texture_name])
					elif texture_name.contains("char"):
						var imported_texture : Texture2D = load("%s/%s" % [sprites_path, texture_name])
						char_textures.append({"texture_name" : texture_name, "texture" : imported_texture})
						#print("Loaded Characters from: %s" % [texture_name])
					else:
						#print("%s not loaded" % [texture_name])
						pass
				else:
					#print("%s not loaded" % [texture_name])
					pass
			else:
				#print("%s is a Directory" % [texture_name])
				pass
			
			texture_name = dir.get_next()
			
	else:
		print("Failed to load %s/%s" % [keyboard_path, keyboard_name])
		pass
	
	textures_array = [char_textures, button_textures]
		
	return textures_array

func load_textures(keyboard_name : String = default_keyboard_configs.keyboard_name) -> Array:
	var texture_list = load_key_textures()
	print("Successfully loaded %s keyboard sprites" % [default_keyboard_configs.keyboard_name])
	#print("Full List: %s" % [texture_list])
	return texture_list
