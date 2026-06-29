extends Control

var open_profiles
var save_profiles

var current_profiles
var new_profile


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	open_profiles = get_node("open_profiles")
	save_profiles = get_node("save_profile")
	
	current_profiles = open_profiles.open_profiles()
	new_profile = get_node("MarginContainer/VBoxContainer/profile_name")
	

func _on_add_profile_pressed() -> void:
	if new_profile not in current_profiles:
		var add_profile = {new_profile : "somethin"}
		current_profiles.merge(add_profile)
	else:
		print("Profile already exists")
		return
		
	save_profiles.save_profiles(current_profiles)
	
func _on_profile_name_text_changed(new_text: String) -> void:
	new_profile = new_text


func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://menus/profiles/profiles_menu.tscn")
