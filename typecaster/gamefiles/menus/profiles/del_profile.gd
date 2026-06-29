extends Control

var open_profiles
var save_profiles

var current_profiles
var profile_to_be_deleted
var del_profile_options

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	open_profiles = get_node("open_profiles")
	save_profiles = get_node("save_profiles")
	
	current_profiles = open_profiles.open_profiles()
	del_profile_options = get_node("menu_wrapper/del_profile_options")
	
	for i in current_profiles:
		var profile_button = Button.new()
		profile_button.text = i
		profile_button.toggle_mode = true
		profile_button.pressed.connect(_on_profile_button_pressed.bind(i))
		print("generating profile button")
		print(i)
		del_profile_options.add_child(profile_button)
	
func _on_profile_button_pressed(button) -> void:
	profile_to_be_deleted = button
	#print(profile_to_be_deleted)

func del_profile(profile_too_be_deleted) -> void:
		if current_profiles.erase(profile_to_be_deleted):
			print("Profile Deleted")
			
		else:
			print("Profile does not exist")
			return
		
		save_profiles.save_profiles(current_profiles)


func _on_delete_pressed() -> void:
	del_profile(profile_to_be_deleted)

func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://menus/profiles/profiles_menu.tscn")
