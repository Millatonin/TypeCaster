extends Node2D

func save_profiles(profiles: Dictionary) -> void:
		var save = FileAccess.open("user://profile_list.save", FileAccess.WRITE)
		var json_string = JSON.stringify(profiles)
			
		save.store_line(json_string)
		
		
		
