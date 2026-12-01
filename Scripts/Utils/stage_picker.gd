extends Node2D

@onready var bg_pa = $BackgroundPa
@onready var bg_pp = $BackgroundPP
@onready var bg_ru = $BackgroundRU

const stage_bounds := Rect2(-500.0, -290.0, 1000.0, 580.0)

func _ready() -> void:
	apply_background(Global.selected_map)

func HideBackground():
	bg_pa.visible = false
	bg_pp.visible = false
	bg_ru.visible = false
	
func apply_background(path: String) -> void:
	if path.contains("RU"):
		HideBackground()
		bg_ru.visible = true
		
	elif path.contains("PP"):
		HideBackground()
		bg_pp.visible = true
		
	elif path.contains("Patio"):
		HideBackground()
		bg_pa.visible = true
	
	else:
		HideBackground()
		bg_pa.visible = true
