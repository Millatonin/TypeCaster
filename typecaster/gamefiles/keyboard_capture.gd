# This script controls the global keyboard input capture.
# To do: continue testing of existing code
# - brainstorm on how to make everything find the updated current input systems

extends Window

# Initialize global variables to record live keyboard inputs
var last_pressed_key: int = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("test!")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _unhandled_key_input(event: InputEvent) -> void:
	if event is InputEventWithModifiers:
		if event.is_command_or_control_pressed():
			print(event.as_text())
			print("command entry start")
		else:
			var timestamp: int = Time.get_ticks_msec()
			var flow_delta: int = timestamp - last_pressed_key
			print(event.as_text())
			print("time since last press: " + str(flow_delta))
			last_pressed_key = timestamp
			
			
			
			
