extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
	
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_play_pressed() -> void:
	get_tree().change_scene_to_file("res://menus/profiles/profiles_menu.tscn")


func _on_settings_pressed() -> void:
	get_tree().change_scene_to_file("res://menus/settings_menu.tscn")


func _on_exit_pressed() -> void:
	get_tree().quit()


func _on_secret_1_pressed() -> void:
	pass # Replace with function body.
