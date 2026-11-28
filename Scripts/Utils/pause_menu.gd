extends ColorRect

var options = preload("res://Scenes/UI/Options.tscn")

var fechando := false
var pronto := false   # só aceita ESC depois que a entrada termina
var pos_painel := Vector2.ZERO

func _ready() -> void:
	$TextureRect/VBoxContainer/Continuar.grab_focus()
	process_mode = Node.PROCESS_MODE_ALWAYS
	get_tree().paused = true
	_animar_entrada()

func _unhandled_input(event: InputEvent) -> void:
	if pronto and not has_node("Options") and event.is_action_pressed("ui_cancel"):
		fechar()
		get_viewport().set_input_as_handled()

func _exit_tree() -> void:
	get_tree().paused = false

# --- Animação ---
func _animar_entrada() -> void:
	var painel: Control = $TextureRect
	pos_painel = painel.position

	# estado inicial
	modulate.a = 0.0
	painel.pivot_offset = painel.size / 2
	painel.scale = Vector2(0.8, 0.8)
	painel.position = pos_painel + Vector2(0, 30)

	var tw := create_tween().set_parallel(true)
	tw.tween_property(self, "modulate:a", 1.0, 0.2)
	tw.tween_property(painel, "scale", Vector2.ONE, 0.4)\
		.set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	tw.tween_property(painel, "position", pos_painel, 0.3)\
		.set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)

	# os botões entram um após o outro
	var i := 0
	for botao in $TextureRect/VBoxContainer.get_children():
		if botao is Control:
			var alvo := 0.6 if botao.has_focus() else 1.0   # respeita o efeito de foco
			botao.modulate.a = 0.0
			tw.tween_property(botao, "modulate:a", alvo, 0.2)\
				.set_delay(0.12 + 0.07 * i)
			i += 1

	await tw.finished
	pronto = true

func fechar() -> void:
	if fechando:
		return
	fechando = true
	var painel: Control = $TextureRect
	painel.pivot_offset = painel.size / 2

	var tw := create_tween().set_parallel(true)
	tw.tween_property(self, "modulate:a", 0.0, 0.18)
	tw.tween_property(painel, "scale", Vector2(0.9, 0.9), 0.18)\
		.set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN)
	tw.tween_property(painel, "position", pos_painel + Vector2(0, 20), 0.18)\
		.set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN)
	await tw.finished
	queue_free()

# --- Botões ---
func _on_continuar_pressed() -> void:
	fechar()

func _on_opcoes_pressed() -> void:
	var opt = options.instantiate()
	opt.name = "Options"   # para o has_node("Options") do ESC reconhecer a tela
	add_child(opt)
	get_tree().paused = true

func _on_menu_pressed() -> void:
	Global.Player1 = null
	Global.Player2 = null
	get_tree().change_scene_to_file("res://Scenes/UI/MainMenu.tscn")
