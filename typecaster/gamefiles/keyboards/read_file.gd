class_name Read
extends Control

var _current_file_path_entry : String
var _read_file_path : String
var _file_string : String

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
######## Public Methods
func read_file(file_path : String) -> String:
	return _read_file(file_path)

######## Private Methods
func _read_file(file_path: String) -> String:
	# Loads the profile dictionary from the profile_list.save file via JSON
	
	var _file_exists : Dictionary = _check_file_path(file_path)
	
	if not _file_exists.exists:
		return _file_exists.msg
	
	var raw_file :  FileAccess = FileAccess.open(file_path, FileAccess.READ)
	
	var loaded_file : String
	
	while raw_file.get_position() < raw_file.get_length():
		var json_string : String = raw_file.get_line()
		var json : JSON = JSON.new()
		var _parse : Error = json.parse(json_string)
		#var profile_data = json.get_data()
		print(json.get_data())
		loaded_file = json.get_data()
		print("Loaded file at %s" % [file_path])
		print("Datatype: %s" % [type_string(typeof(loaded_file))])
		
		var _loaded_string_display : TextEdit = $gui_vbox/loaded_text_vbox/loaded_string
		type_string(typeof(_loaded_string_display))
		_loaded_string_display.text = loaded_file
		
	return loaded_file
		
func _check_file_path(file_path : String) -> Dictionary:
	# Checks a filepath to verify its existence as typed
	var _result : int
	var _return_string : String
	
	if not FileAccess.file_exists(file_path):
		print("file does not exist: %s" % [file_path])
		_return_string = "File does not exist: %s" % [file_path]
		_result = 0
	else: 
		print("file exista: %s" % [file_path])
		_return_string = "File exists: %s" % [file_path]
		_result = 1
	
	var _return_dict : Dictionary = {"exists" : _result, "msg" : _return_string}
		
	return _return_dict

func _on_file_path_entry_text_changed(new_text: String) -> void:
	#updates the filepath to be read and to be dynamically checked
	var file_path_display_label = $gui_vbox/file_path_display
	
	_current_file_path_entry = new_text
	if _current_file_path_entry == "":
		file_path_display_label.text = _current_file_path_entry
	else:
		file_path_display_label.text = _check_file_path(_current_file_path_entry).msg
	return

func _on_load_button_pressed() -> void:
	#attempts to read the entry stored in _current_file_path_entry
	var _read_file_display_box : TextEdit = $gui_vbox/loaded_text_vbox/loaded_string
	
	_read_file_path = _current_file_path_entry
	
	_file_string = _read_file(_read_file_path)
	_read_file_display_box.text = _file_string
	


func _on_exit_button_pressed() -> void:
	get_tree().quit()
	return
