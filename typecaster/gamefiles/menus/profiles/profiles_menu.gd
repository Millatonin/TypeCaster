extends Control

var open_profiles

var current_profiles
var profile_options


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	open_profiles = get_node("open_profiles")
	profile_options = get_node("MarginContainer/profile_options")
	current_profiles = open_profiles.open_profiles()
	
	for i in current_profiles:
		var profile_button = Button.new()
		profile_button.text = i
		profile_button.toggle_mode = true
		profile_button.pressed.connect(_on_profile_select_pressed.bind(i))
		print("generating profile button")
		print(i)
		profile_options.add_child(profile_button)
		
func _on_profile_select_pressed(profile) -> void:
	print("Selected profile: ", profile)

func _on_new_profile_pressed() -> void:
	get_tree().change_scene_to_file("res://menus/profiles/new_profile.tscn")
	
func _on_del_profile_pressed() -> void:
	get_tree().change_scene_to_file("res://menus/profiles/del_profile.tscn")

func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://menus/main_menu.tscn")
