class_name MakeKeyboard
extends Control
# Module used by typecaster to translate user input into 
# formatted keyboard configs

var keyboards_configs_path : String = "user://gamedata/keyboard_configs/"
var profile_configs_path : String = "user://gamedata/profiles/"
var _configs_path : String = "user://gamedata/_configs/"
var saves_path : String = "user://gamedata/saves/"

var _acceptable_file_types : Array[String] = [".png"]

var _default_keyboard : String = "user://gamedata/keyboard_configs/_default_keyboard"

var _default_key_args : Dictionary = {
	"key_name": "default",
	"key" : PackedVector2Array(),
	"shift" : PackedVector2Array(),
	"size" : Vector2(1.0,1.0),
	"standard_unit_px" : Vector2(32.0, 32.0),
	"button_texture" : "",
	"button_texture_frames" : Vector2(1,1),
	"button_texture_standard_unit" : Vector2(1.0, 1.0),
	"key_texture_large_full" : "",
	"key_texture_large_full_frames" : Vector2(10,10),
	"key_texture_large_full_standard_unit" : Vector2(0.5, 0.5),
	"key_texture_large_narrow" : "",
	"key_texture_large_narrow_frames" : Vector2(10,10),
	"key_texture_large_narrow_standard_unit" : Vector2(0.25, 0.5),
	"key_texture_small_full" : "",
	"key_texture_small_full_frames" : Vector2(10,10),
	"key_texture_small_full_standard_unit" : Vector2(0.25, 0.25)
}

var _default_keyboard_args : Dictionary = {
	"keyboard_name" : "_default_keyboard",
	"keyboard_array" : [
		[_default_key_args.duplicate(true)],
		[_default_key_args.duplicate(true)], 
		[_default_key_args.duplicate(true)]
		],
	"keyboard_texture" : [{
		"texture_name" : "default_keyboard_texture",
		"texture_standard_unit_px" : Vector2(840, 280),
		"texture_standard_unit" : Vector2(1, 1),
		"texture_frames" : Vector2(1, 1),
		"texture_path" : ""
		}]
}

var _keyboard_args : Dictionary = {
	"keyboard_name" : "",
	"keyboard_configs_path" : "",
	"keyboard_configs_text" : "",
	"keyboard_array_path" : "",
	"keyboard_textures_path" : ""
}

var _current_entry_args : Dictionary = _keyboard_args.duplicate(true)

var _is_valid_keyboard : bool = false



######## Builtin Functions ########
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	

######## Public Methods ########

func set_keyboard(new_args : Dictionary) -> void:
	_set_keyboard_args(new_args)
	return
	

######## Private Methods ########

func _set_keyboard_args(new_args : Dictionary) -> void:
	for arg : String in new_args:
		_keyboard_args[arg] = new_args[arg]
	return
	
	
func _check_keyboard_args(new_args : Dictionary) -> Dictionary:
	
	return {}
	
	
func _check_key_array_key_format(key_line : String) -> bool:
	var _is_valid_key_line : bool = true
	
	var key_line_chars : Array = key_line.split(",",true,5)
	
	if key_line_chars == null:
		print("invalid key formatting")
		_is_valid_key_line = false
	else:
		if key_line_chars.size() <= 0:
			print("found row break")
			
		elif key_line_chars.size() > 0:
			var verify_standard_unit_int : int = int(key_line_chars[-1])
			if verify_standard_unit_int == null:
				print("invalid standard unit definition")
				_is_valid_key_line = false
			
	return _is_valid_key_line
	
	
func _check_keyboard_is_valid(new_args : Dictionary) -> bool:
	# determines if the variuos entered values coordinate into a valid keyboard
	_is_valid_keyboard = true
	
	for arg : String in new_args:
		#checking each argument in the passed new_args
		if arg == "keyboard_name":
			# check if the keyboard already exists within the keyboards_config folder
			# if exists, need to implement populating the gui with those settings
			# i.e. loading the keyboard_configs file, updating the preview, etc.
			var _keyboard_exists_already : bool = FileAccess.file_exists("%s_%s" % [keyboards_configs_path, new_args[arg]])
			if _keyboard_exists_already:
				$gui_vbox/buttons_hbox/save_keyboard.text = "Replace Keyboard"
				
		elif arg == "keyboard_array_path":
			# check to see if the path points to a properly formatted .txt file
			var array_file : FileAccess = FileAccess.open(new_args[arg], FileAccess.READ)
			var key_line : String = array_file.get_line()
			
			while key_line:
				_is_valid_keyboard = _check_key_array_key_format(key_line)
				
		elif arg == "keyboard_config_path" :
			# checks to see if the path points to ap roperly formatted .txt file
			# displays the contents of the file if valid in $gui_vbox/key_array_vbox/key_configs_entry
	
			if not FileAccess.file_exists(new_args[arg]):
				print("keyboard config file not found")
				_is_valid_keyboard = false
			else:
				var keyboard_config_file = FileAccess.open(new_args[arg],FileAccess.READ_WRITE)
				_current_entry_args["keyboard_config_text"] = keyboard_config_file.get_as_text()
				$gui_vbox/key_array_vbox/key_configs_entry.text = _current_entry_args["keyboard_config_text"]
				
			
		elif arg == "keyboard_textures_path":
			# checks to see if the path points to a properly formattedd texture directory
			# only _acceptable_file_types are allowed
			
			var textures_dir : DirAccess = DirAccess.open(new_args[arg])
			
			if textures_dir:
				textures_dir.list_dir_begin()
				var tex_file : String = textures_dir.get_next()
				while tex_file:
					if textures_dir.current_is_dir():
						print(" invalid directory %s" % [tex_file])
						_is_valid_keyboard = false
					else:
						print("Found file: " + tex_file)
						
						var _valid_file_type : bool = false
						for type : String in _acceptable_file_types:
							if tex_file.containsn( type):
								_valid_file_type = true
						
						if not _valid_file_type:
							_is_valid_keyboard = false
							print("invalid file type %s" % [tex_file])
					tex_file = textures_dir.get_next()
			else:
				print("An error occurred when trying to access the path.")
					
	return _is_valid_keyboard
	
	
######## Entry Handlers ########

func _on_exit_button_pressed() -> void:
	get_tree().quit()
	return

func _on_keyboard_name_entry_text_changed(new_text: String) -> void:
	_current_entry_args["keyboard_name"] = new_text
	return


func _on_keyboard_configs_path_entry_text_changed(new_text: String) -> void:
	_current_entry_args["keyboard_configs_path"] = new_text


func _on_key_array_file_path_entry_text_changed(new_text: String) -> void:
	_current_entry_args["keyboard_array_path"] = new_text
	

func _on_preview_button_pressed() -> void:
	pass

func _on_key_configs_entry_text_changed() -> void:
	pass # Replace with function body.	

func _on_save_keyboard_pressed() -> void:
	# checks provided pathways for valid filetypes
	# if valid then constructs the keyboard resource at keyboard_configs_path
	# directory: _keyboard_name
	#	config file: _keyboard_name_configs.txt
	#	config file: _keyboard_name_configs.txt
	#	directory: _textures
	#		accepted filetype: .png only
	return
