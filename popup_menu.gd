extends CanvasLayer

var is_feature_enabled: bool = false

#Accessing each button
@onready var dip: Button = %"dip-button"
@onready var orion: Button = %"orion-button"
@onready var summer: Button = %"summer-button"
@onready var great: Button = %"great-button"
@onready var w: Button = %"w-button"

#Accessing each button's animations
@onready var dip_ani: AnimatedSprite2D = $"book/dip-check"
@onready var orion_ani: AnimatedSprite2D = $"book/orion-check"
@onready var summer_ani: AnimatedSprite2D = $"book/summer-tri-check"
@onready var great_ani: AnimatedSprite2D = $"book/great-square"
@onready var w_ani: AnimatedSprite2D = $"book/w-asterism"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	dip.button_pressed = Global.button_states["dip"]
	orion.button_pressed = Global.button_states["orion"]
	summer.button_pressed = Global.button_states["summer"]
	great.button_pressed = Global.button_states["great"]
	w.button_pressed = Global.button_states["w"]
	
	_update_visuals(dip_ani, dip.button_pressed)
	_update_visuals(orion_ani, orion.button_pressed)
	_update_visuals(summer_ani, summer.button_pressed)
	_update_visuals(great_ani, great.button_pressed)
	_update_visuals(w_ani, w.button_pressed)
	

func _update_visuals(ani_node: AnimatedSprite2D, is_on: bool) -> void:
	if is_on:
		ani_node.play("selected")
	else:
		ani_node.play("unselected")
		

func _on_dipbutton_toggled(toggled_on: bool) -> void:
	Global.button_states["dip"] = toggled_on
	_update_visuals(dip_ani, toggled_on)


func _on_orionbutton_toggled(toggled_on: bool) -> void:
	Global.button_states["orion"] = toggled_on
	_update_visuals(orion_ani, toggled_on)


func _on_summerbutton_toggled(toggled_on: bool) -> void:
	Global.button_states["summer"] = toggled_on
	_update_visuals(summer_ani, toggled_on)


func _on_greatbutton_toggled(toggled_on: bool) -> void:
	Global.button_states["great"] = toggled_on
	_update_visuals(great_ani, toggled_on)


func _on_wbutton_toggled(toggled_on: bool) -> void:
	Global.button_states["w"] = toggled_on
	_update_visuals(w_ani, toggled_on)
