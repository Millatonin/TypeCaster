extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_save_profile({"username" : "Emme"})

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _save_profile(profile: Dictionary) -> int:
		var save = FileAccess.open("user://profile_list.save", FileAccess.WRITE)
		var json_string = JSON.stringify(profile)
		
		save.store_line(json_string)
		
		return 1
		
func save_profile(profile: Dictionary) -> int:
	return _save_profile(profile)
	
		
		
		
		
