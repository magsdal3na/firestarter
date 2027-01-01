extends CanvasLayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_on_proceed_pressed()
	await _on_proceed_pressed()
	get_tree().change_scene_to_file("res://main.tscn")



func _on_proceed_pressed() -> void:
	while %final_text.visible == false:
		if %text_1.visible == false:
			%text_1.visible = true
			pass
		elif %text_1.visible == true:
			%text_1.visible = false
			%text_2.visible = true
			pass
		elif %text_2.visible == true:
			%text_2.visible = false
			%text_3.visible = true
		elif %text_3.visible == true:
			%text_3.visible = false
			%final_text.visible = true
		else:
			break
	
	
