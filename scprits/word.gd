extends Node2D

@export var speed := 100.0
var word_text := "hack"

func _ready():
	update_visual("")

func _process(delta):
	position.y += speed * delta

	if position.y > 800:
		queue_free()


func update_visual(current_input):

	var typed_length = current_input.length()

	var typed = word_text.substr(0, typed_length)
	var remaining = word_text.substr(typed_length)

	$Label.bbcode_text = \
	"[color=#00ff00]" + typed + "[/color]" + remaining
	
func set_targeted(value):

	if value:
		scale = Vector2(1.2, 1.2)
	else:
		scale = Vector2(1, 1)

func flash_error():

	modulate = Color.RED
	
	await get_tree().create_timer(0.1).timeout

	modulate = Color.WHITE

func eliminar():
	$Particulas/CPUParticles2D.emitting = true
