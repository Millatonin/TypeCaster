extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func save_file(path : String, content : String, args : Array = []) -> void:
	
	if not FileAccess.file_exists(path):
		print("file does not exist : %s" % [path])
		
	var file : FileAccess = FileAccess.open(path, FileAccess.WRITE)
	file.store_string(content)
	file.close()

func load_file(path : String, args : Array = []) -> String:
	
	if not FileAccess.file_exists(path):
		print("file does not exist : %s" % [path])
		return ""
	else:
		var file : FileAccess = FileAccess.open(path, FileAccess.READ)
		var content : String = file.get_as_text()
		file.close()
		return content
