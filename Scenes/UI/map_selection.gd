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

func _ready() -> void:
	print("rodano")
	print("Inicial: ", map_patio.position)
	
	OpenMaps()
	await get_tree().create_timer(1.0).timeout
	print("Depois de abrir: ", map_patio.position)
	
	CloseMaps()
	await get_tree().create_timer(1.0).timeout
	print("Depois de fechar: ", map_patio.position)

	
func OpenMaps():
	var maps := [map_patio, map_pp, map_ru]
	var target_size = Vector2(115, 80)
	var tween = create_tween()

	tween.tween_property(btn_random, "position:y", -20, .25)	
	for i in range(maps.size()):
		var map = maps[i]
		var target_pos = map.position - (target_size - map.size) / 2.0
		
		var fator_direcao = i - 1
		target_pos.y += fator_direcao * 11.0
		
		tween.tween_property(map, "size", target_size, 0.25)
		tween.parallel().tween_property(map, "position", target_pos, 0.25)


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
