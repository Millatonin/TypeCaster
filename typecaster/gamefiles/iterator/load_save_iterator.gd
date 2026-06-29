extends Node2D

@export var iterator_path : String = "user://gamedata/iterators/"
@onready var load_save_path : Node2D = $LoadSaveTxtFile
var file_save_load : Node

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	file_save_load = load_save_path
	run_test()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func load_iterator(iterator_name : String) -> Array:
	var iterator_save_path : String = iterator_path + iterator_name + ".dat"
	
	if not FileAccess.file_exists(iterator_save_path):
		print("load creating new iterator : %s" % [iterator_save_path])
	else:
		print("load opening iterator : %s" % [iterator_save_path])	
	
	var iterator_file : String = file_save_load.load_file(iterator_save_path)
	var iterator_data : Array = []
	print(iterator_file)
	
	for line : String in iterator_file:
#####jHere is where you left off to generate the correct data structure from the iterator file
		iterator_data.append(line)
	return iterator_data
	
func save_iterator(iterator_name : String, iterator_data : Array = [], args : Array = []) -> void:
	var iterator_save_path : String = iterator_path + iterator_name + ".dat"
	
	if not FileAccess.file_exists(iterator_save_path):
		print("savce creating new iterator : %s" % [iterator_save_path])
	else:
		print("save opening iterator : %s" % [iterator_save_path])	
		
	var iterator_data_as_text : String = ""
	for line : String in iterator_data:
		iterator_data_as_text = iterator_data_as_text + line + "\n"
		
	#print(iterator_data_as_text)
	
	file_save_load.save_file(iterator_save_path, iterator_data_as_text)
	return


func run_test() -> void:
	var default_iterator_name : String = "default"
	print("saving iterator")
	save_iterator(default_iterator_name, ["1","2","3","somehintg","12 92 22 65 4 11"])
	print("loading iterator")
	var iterator : Array = load_iterator(default_iterator_name)
	print(iterator)
	pass
