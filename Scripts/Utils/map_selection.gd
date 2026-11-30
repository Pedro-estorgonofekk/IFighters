extends Control

signal map_selected(map: String)

@onready var map_patio = $BTNPatio
@onready var map_pp = $BTNPP
@onready var map_ru = $BTNRU
@onready var btn_random = $RandomButton

@onready var mk_patio = $"../MKPatio"
@onready var mk_pp = $"../MKPP"
@onready var mk_ru = $"../MKRU"

@onready var p1 = $"../Personagem1"

var map_paths = {
	"Patio": "res://Assets/Sprites/Mapas/Patio.png",
	"PP": "res://Assets/Sprites/Mapas/PP.jpeg",
	"RU": "res://Assets/Sprites/Mapas/RU.jpg"
}

var map_mode: bool = false	

func _ready() -> void:
	
	$BTNPatio/Button.pressed.connect(func(): _on_map_pressed(map_paths["Patio"]))
	$BTNPP/Button.pressed.connect(func(): _on_map_pressed(map_paths["PP"]))
	$BTNRU/Button.pressed.connect(func(): _on_map_pressed(map_paths["RU"]))
	$RandomButton.pressed.connect(func(): _on_map_pressed(map_paths.values().pick_random()))
	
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
		
		tween.tween_property(map, "size", target_size, 0.25)\
		.set_trans(Tween.TRANS_SINE)\
		.set_ease(Tween.EASE_OUT)
		
		tween.parallel().tween_property(map, "position", target_pos, 0.25)\
		.set_trans(Tween.TRANS_SINE)\
		.set_ease(Tween.EASE_OUT)
		
	await tween.finished
	SetButtonsEnabled(true)
	btn_random.grab_focus()
		
func CloseMaps() -> void:
	map_mode = false
	SetButtonsEnabled(false)
	get_viewport().gui_release_focus()
	
	var maps := [map_patio, map_pp, map_ru]
	var markers := [mk_patio, mk_pp, mk_ru]
	var target_size = Vector2(69, 69)
	
	# Cria um Tween novo e faz TODAS as animações abaixo rodarem juntas
	var tween = create_tween().set_parallel(true)
	tween.set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	
	for i in range(maps.size()):
		var map = maps[i]
		tween.tween_property(map, "size", target_size, 0.25)\
		.set_trans(Tween.TRANS_SINE)\
		.set_ease(Tween.EASE_OUT)
		
		tween.tween_property(map, "global_position", markers[i].global_position, 0.25)\
		.set_trans(Tween.TRANS_SINE)\
		.set_ease(Tween.EASE_OUT)

	tween.tween_property(btn_random, "position", Vector2(1, -1.0), 0.25)\
		.set_trans(Tween.TRANS_SINE)\
		.set_ease(Tween.EASE_OUT)

	await tween.finished
	
	btn_random.grab_focus()
	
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
	]
	
	for btn in buttons:
		btn.disabled = not enabled
		btn.focus_mode = Control.FOCUS_ALL if enabled else Control.FOCUS_NONE
		btn.mouse_filter = Control.MOUSE_FILTER_STOP if enabled else Control.MOUSE_FILTER_IGNORE
