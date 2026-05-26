extends Node2D

var current_input := ""
var target_word = null

var word_scene = preload("res://objects/word.tscn")

var words = [
	"hack",
	"firewall",
	"kernel",
	"access"
]

func _ready() -> void:
	randomize()
	$SpawnTimer.timeout.connect(spawn_word)
	
func spawn_word():
	var word = word_scene.instantiate()
	word.word_text = words.pick_random()
	
	word.position.x = randf_range(0, 1100)
	word.position.y = 0
	
	$WordContainer.add_child(word)

func _input(event: InputEvent) -> void:
	if event is InputEvent and event.is_pressed():
		var key = event.as_text().to_lower()
		
		if key.length() == 1 and key.unicode_at(0) >= 97 and key.unicode_at(0) <= 122:
			process_input(key)
			
func process_input(letter):
	if target_word == null:
		for word in $WordContainer.get_children():
			if word.word_text.begins_with(letter):
				target_word = word
				target_word.set_targeted(true)
				break
				
	if target_word != null:
		current_input += letter
		target_word.update_visual(current_input)
		print(current_input)
		
		if target_word.word_text.begins_with(current_input):
				if current_input == target_word.word_text:
					target_word.set_targeted(false)
					target_word.queue_free()
					
					target_word = null
					current_input = ""
		else:
			target_word.flash_error()
			target_word.set_targeted(false)
			target_word.update_visual("")
			current_input = ""
			target_word = null
