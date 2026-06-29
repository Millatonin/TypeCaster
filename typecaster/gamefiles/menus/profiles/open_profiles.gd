extends Node2D

# script containing the protocol for loading profiles
# from profile_list.save

func open_profiles() -> Dictionary:
	# Loads the profile dictionary from the profile_list.save file via JSON
	
	if not FileAccess.file_exists("user://profile_list.save"):
		return {}
		
	var profile_list = FileAccess.open("user://profile_list.save", FileAccess.READ)
	
	var profile_loaded
	
	while profile_list.get_position() < profile_list.get_length():
		var json_string = profile_list.get_line()
		var json = JSON.new()
		var _parse = json.parse(json_string)
		#var profile_data = json.get_data()
		print(json.get_data())
		profile_loaded = json.get_data()
	
	if typeof(profile_loaded) == TYPE_DICTIONARY:
		#print("Confirmed type dictie dictionary")onary")
		#print(profile_loaded)
		return profile_loaded
	else:
		print("Failed to load profile list")
		return {}
