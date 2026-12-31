extends CanvasLayer

var is_feature_enabled: bool = false

@onready var dip: Button = %"dip-button"
@onready var orion: Button = %"orion-button"
@onready var summer: Button = %"summer-button"
@onready var great: Button = %"great-button"
@onready var w: Button = %"w-button"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	dip.button_pressed = Global.button_states["dip"]
	
	_update_dip_visuals(dip.button_pressed)


func _on_dipbutton_toggled(toggled_on: bool) -> void:
	if toggled_on == true:
		$"book/dip-check".play("selected")
		Global.is_feature_enabled = true
	if toggled_on == false:
		$"book/dip-check".play("unselected")
		Global.is_feature_enabled = false
		
func _update_dip_visuals(is_on: bool) -> void:
	if is_on:
		$"book/dip-check".play("selected")
	else:
		$"book/dip-check".play("unselected")



func _on_orionbutton_toggled(toggled_on: bool) -> void:
	if toggled_on == true:
		$"book/orion-check".play("selected")
	if toggled_on == false:
		$"book/orion-check".play("unselected")


func _on_summerbutton_toggled(toggled_on: bool) -> void:
	if toggled_on == true:
		$"book/summer-tri-check".play("selected")
	if toggled_on == false:
		$"book/summer-tri-check".play("unselected")


func _on_greatbutton_toggled(toggled_on: bool) -> void:
	if toggled_on == true:
		$"book/great-square".play("selected")
	if toggled_on == false:
		$"book/great-square".play("unselected")


func _on_wbutton_toggled(toggled_on: bool) -> void:
	if toggled_on == true:
		$"book/w-asterism".play("selected")
	if toggled_on == false:
		$"book/w-asterism".play("unselected")
