class_name Write
extends Control

var _current_file_path_entry : String
var _current_write_data_entry : String
var _current_file_name_entry : String

var _write_file_path : String
var _file_string : String
var _file_name : String

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
	
	
####### Public Methods
func write_file(file_name : String, file_path : String, data : String) -> void:
	_write_file(file_name, file_path, data)
	return



######## Private Methods
func _write_file(file_name : String, file_path : String, data: String) -> Dictionary:
	# writes data string into a json as provided with no conversions
	
	var _file_write_path : String = "%s/%s.json" % [file_path, file_name]
	
	var _file_exists : Dictionary = _check_file_path(file_path)
	
	if not _file_exists.exists:
		return _file_exists
	
	var _write_dest : FileAccess = FileAccess.open(_file_write_path, FileAccess.WRITE)
	var _json_string : String = JSON.stringify(data)
		
	_write_dest.store_line(_json_string)
	
	var _write_success_results : Dictionary = {
		"written" : 0, 
		"msg" : "Successfully Wrote file %s.json to %s" % [file_name, file_path]
		}
	
	return _write_success_results
	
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
	
func _update_file_path() -> void:
	var file_path_display_label : Label = $gui_vbox/file_path_display
	if _current_file_name_entry == "" and _current_file_path_entry == "":
		file_path_display_label.text = "Save File As:"
	else:
		if _check_file_path(_current_file_path_entry).exists:
			file_path_display_label.text = "Overwrite File: %s/%s.json" % [_current_file_path_entry, _current_file_name_entry]
		else:
			file_path_display_label.text = "Save File As: %s/%s.json" % [_current_file_path_entry, _current_file_name_entry]
	return

func _on_write_button_pressed() -> void:
	#attempts to read the entry stored in _current_file_path_entry
	var _write_file_display_box : Label = $gui_vbox/loaded_text_vbox/write_text_label
	
	_write_file_path = _current_file_path_entry
	_file_string = _current_write_data_entry
	_file_name = _current_file_name_entry
	print(_file_name)
	print(_write_file_path)
	print(_file_string)
	_write_file(_file_name, _write_file_path, _file_string)
	_write_file_display_box.text = "File %s.json Written Successfully: %s/%s.json" % [_file_name, _write_file_path, _file_name]
	
func _on_exit_button_pressed() -> void:
	get_tree().quit()
	return

func _on_file_name_entry_text_changed(new_text: String) -> void:
	_current_file_name_entry = new_text
	_update_file_path()
	return
	
func _on_file_path_entry_text_changed(new_text: String) -> void:
	#updates the filepath to be read and to be dynamically checked
	_current_file_path_entry = new_text
	_update_file_path()
	return

func _on_write_string_text_changed() -> void:
	var _write_data : String = $gui_vbox/loaded_text_vbox/write_string.text
	_current_write_data_entry = _write_data
	return
