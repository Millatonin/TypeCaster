class_name LiveTypingStats
extends Control

# Defines the object LiveTypingStats which stores the most recent
# string of keypresses and structures them for analysis, i.e. groups
# the inputs into words, sentences, paragraphs, as well as performing
# flow and accuracy analysis. 
#
# wpm is calculated across the whole paragraph but produces results after
#  completion of the first word. We'll see if its necesary to isolate the 
# 	most recent word for analysis or not 
#
# flow is calculated across the whole paragraph but begins producing results
# 	after the first 5 keypresses. Flow is defined as the proportion of the size
# 	of the delay between chracters, where a flow of 1 is identical delays,
# 	greater than 1 is faster than the previous press, and less than 1 is slower
#
# accuracy is calculated by comparing the input keypress with the intended 
# 	key entry.

@export var live_typing_stats : Dictionary = {
	"wpm" : 0,
	"flow" : 0,
	"accuracy" : 0,
	"key_presses" : [],
	"last_word" : [],
	"last_sentence" : [],
	"5_word_max_delta" : 0,
	"ctrl_active" : false
}

var one_minute : float = 60000

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
	
######## Public Methods ########

func update(verbose : bool = false) -> void:
	_update()
	return
	
func add(key : Dictionary, verbose : bool = false) -> void:
	_add(key)
	return
	
	
######## Private Methods ########

# Method adding a keypress dictionary to the analysis structure
func _add(key : Dictionary, verbose : bool = false) -> void:
	if verbose:
		print("Adding key to the stats!")
	return
	
func _update(verbose : bool = false) -> void:
	if verbose:
		print("Updating the Live Typing Stats")
	_update_wpm()
	_update_flow()
	_update_accuracy()
	return

func _update_wpm() -> void:
	var wpm : float = 0
	var last_word : Array = live_typing_stats.last_word
	var last_sentence : Array = live_typing_stats.last_sentence
	
	var word_delta : float = 0
	var word_str : String = ""
	
	var wpm_display : Label = $ui_vbox/live_stats_hbox/wpm_vbox/wpm_display
	
	var word_len : int = len(last_word)
	var sentence_len : int = len(last_sentence)
	
	if word_len >= 5:
		for i : int in range(0,word_len):
			word_str = word_str + last_word[i][0]
		
		word_delta = last_word[-1][1] - last_word[0][1]
		print("%s in %d msec" % [word_str, word_delta])
		
		live_typing_stats.last_sentence.append([word_str,word_delta])
		live_typing_stats.last_word = []
		
	if sentence_len >= 5:
		var word_delta_avg : float = 0
		for i : int in range(0, sentence_len):
			# print("adding %f to word average %f" % [last_sentence[i][1], word_delta_avg])
			word_delta_avg += last_sentence[i][1]	
		word_delta_avg = float(word_delta_avg) / float(sentence_len)
		print(word_delta_avg)
		
		##### I dont really understand why this quantity is divided by 5 to make work?
		wpm = (one_minute / word_delta_avg) / 5
		
		print("updated wpm to %f" % [wpm])
		wpm_display.text = str(round(wpm))
		live_typing_stats.last_sentence = []
		
	else:
		pass
	return
	

func _update_flow() -> void:
	pass
	
func _update_accuracy() -> void:
	pass
