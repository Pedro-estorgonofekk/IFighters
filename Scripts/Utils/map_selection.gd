extends Control

signal map_selected(map: String)

@onready var map_patio = $BTNPatio
@onready var map_pp = $BTNPP
@onready var map_ru = $BTNRU
@onready var btn_random = $RandomButton

var map_paths = {
	"Patio": "res://Assets/Sprites/Mapas/Patio.jpg",
	"PP": "res://Assets/Sprites/Mapas/PP.jpg",
	"RU": "res://Assets/Sprites/Mapas/RU.jpg"
}

var map_mode: bool = false	

func _ready() -> void:
	OpenMaps()
	
func OpenMaps():
	var maps := [map_patio, map_pp, map_ru]
	var target_size = Vector2(115, 80)
	var tween = create_tween()
	
	map_mode = true
	SetButtonsEnabled(false)
	
	tween.tween_property(btn_random, "position:y", -20, .25)	
	
	for i in range(maps.size()):
		var map = maps[i]
		var target_pos = map.position - (target_size - map.size) / 2.0
		
		var fator_direcao = i - 1
		target_pos.y += fator_direcao * 11.0
		
		tween.tween_property(map, "size", target_size, 0.25)
		tween.parallel().tween_property(map, "position", target_pos, 0.25)
		
	await tween.finished
	SetButtonsEnabled(true)
	btn_random.grab_focus()
		
func CloseMaps():
	var maps := [map_patio, map_pp, map_ru]
	var target_size = Vector2(69, 69)
	var tween = create_tween()
	
	for i in range(maps.size()):
		var map = maps[i]
		var target_pos = map.position - (target_size - map.size) / 2.0
		
		var fator_direcao = i - 1
		target_pos.y -= fator_direcao * 11.0
		
		tween.tween_property(map, "size", target_size, 0.25)
		tween.parallel().tween_property(map, "position", target_pos, 0.25)

	tween.tween_property(btn_random, "position:y", 1, .25)

func _on_map_pressed(path: String):
	if not map_mode:
		return
		
	map_mode = false
	SetButtonsEnabled(false)
	get_viewport().gui_release_focus()
	Global.selected_map = path
	
	await CloseMaps()
	map_selected.emit(path)
	
func SetButtonsEnabled(enabled: bool):
	var buttons: Array[BaseButton] = [
		map_patio.get_node("Button"),
		map_pp.get_node("Button"),
		map_ru.get_node("Button"),
		btn_random
	]
	
	for btn in buttons:
		btn.disabled = not enabled
		btn.focus_mode = Control.FOCUS_ALL if enabled else Control.FOCUS_NONE
		btn.mouse_filter = Control.MOUSE_FILTER_STOP if enabled else Control.MOUSE_FILTER_IGNORE
