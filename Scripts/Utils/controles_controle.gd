extends ColorRect

var fechando := false
var pronto := false   # só aceita ESC depois que a entrada termina
var pos_painel := Vector2.ZERO
var cor_fundo := 0.0

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	_animar_entrada()

func _unhandled_input(event: InputEvent) -> void:
	if pronto and event.is_action_pressed("ui_cancel"):
		fechar()
		get_viewport().set_input_as_handled()

# --- Animação ---
func _animar_entrada() -> void:
	var painel: Control = $TextureRect
	pos_painel = painel.position
	cor_fundo = color.a

	# estado inicial: fundo transparente, painel menor, mais baixo e invisível
	color.a = 0.0
	painel.pivot_offset = painel.size / 2
	painel.modulate.a = 0.0
	painel.scale = Vector2(0.8, 0.8)
	painel.position = pos_painel + Vector2(0, 30)

	var tw := create_tween().set_parallel(true)
	tw.tween_property(self, "color:a", cor_fundo, 0.2)
	tw.tween_property(painel, "modulate:a", 1.0, 0.2)
	tw.tween_property(painel, "scale", Vector2.ONE, 0.4)\
		.set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	tw.tween_property(painel, "position", pos_painel, 0.3)\
		.set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)

	# o conteúdo (título, textos, ícones e dica) entra um após o outro
	var i := 0
	for filho in painel.get_children():
		if filho is Control:
			filho.modulate.a = 0.0
			tw.tween_property(filho, "modulate:a", 1.0, 0.2)\
				.set_delay(0.12 + 0.04 * i)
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
	tw.tween_property(self, "color:a", 0.0, 0.18)
	tw.tween_property(painel, "modulate:a", 0.0, 0.18)
	tw.tween_property(painel, "scale", Vector2(0.9, 0.9), 0.18)\
		.set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN)
	tw.tween_property(painel, "position", pos_painel + Vector2(0, 20), 0.18)\
		.set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN)
	await tw.finished
	queue_free()
