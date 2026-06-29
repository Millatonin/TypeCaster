extends TextureRect


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var default_button_texture : Texture2D = load("res://gamefiles/keyboards/default/sprites/default_2.00_key.png")
	var button_rect = get_node("TextureRect")
	
	var frame_size = Vector2(32,32)
	var frame_position = Vector2(0,0)
	var tex_anim_rect = Vector2(0,0)
	
	var src_rect = Rect2(frame_position, default_button_texture.get_size())
	var frame_rect = Rect2(frame_position, frame_size)
	
	button_rect.set_texture(default_button_texture)
	button_rext.draw_rect_region()
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
