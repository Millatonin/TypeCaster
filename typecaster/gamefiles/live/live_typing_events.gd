extends Control

@export var transcription_text : String = "This is a test of how quickly, accurately, and smoothly you can type this sentence!"

@export var command_dict : Dictionary = {
	"exit" : _exit_window(),
	"switch" : _switch_window(),
	"scream" : "Scream!"
}

var one_minute : float = 60000.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _input(event: InputEvent) -> void:
	pass

func _exit_window(verbose : int = 0) -> bool:
	if verbose:
		print("exiting window (not really)")
	return true
	
func _switch_window(verbose : int = 0) -> bool:
	if verbose:
		print("Switching window!")
	return true
	
