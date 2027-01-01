@tool

extends RichTextEffect
class_name TextEffect

var bbcode := "text"
var chars_per_second := 20.0 #typing speed
var wave_amp := 1.0 #wave height
var wave_freq := 3.0 #wave speed
var wave_stagger := 1.5 # phase offset between each letter

func _process_custom_fx(char_fx: CharFXTransform) -> bool:
	# Calculates when the next letter should appear
	var reveal_time := char_fx.relative_index / chars_per_second
	
	# Hide the character until its time arrives
	if char_fx.elapsed_time < reveal_time:
		char_fx.color.a = 0.0
	else:
		char_fx.color.a = 1.0
	
	
	#Staggers each letter using global elapsed_time and relative_index
	var phase := (char_fx.elapsed_time * wave_freq) - (char_fx.relative_index * wave_stagger)
	char_fx.offset.y += sin(phase) * wave_amp
		
	return true
