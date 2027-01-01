extends ColorRect

var fechando := false
var pronto := false   # só aceita ESC depois que a entrada termina
var pos_final := Vector2.ZERO

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	_animar_entrada()

func _unhandled_input(event: InputEvent) -> void:
	if pronto and event.is_action_pressed("ui_cancel"):
		fechar()
		get_viewport().set_input_as_handled()

# --- Animação ---
func _animar_entrada() -> void:
	pos_final = position
	pivot_offset = size / 2

	# estado inicial: transparente, menor e um pouco abaixo
	modulate.a = 0.0
	scale = Vector2(0.85, 0.85)
	position = pos_final + Vector2(0, 25)

	var tw := create_tween().set_parallel(true)
	tw.tween_property(self, "modulate:a", 1.0, 0.2)
	tw.tween_property(self, "scale", Vector2.ONE, 0.4)\
		.set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	tw.tween_property(self, "position", pos_final, 0.3)\
		.set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)

	# o conteúdo (títulos, linhas, dica) aparece em sequência
	var i := 0
	for filho in get_children():
		if filho is Control:
			filho.modulate.a = 0.0
			tw.tween_property(filho, "modulate:a", 1.0, 0.2)\
				.set_delay(0.1 + 0.05 * i)
			i += 1

	await tw.finished
	pronto = true

func fechar() -> void:
	if fechando:
		return
	fechando = true
	pivot_offset = size / 2

	var tw := create_tween().set_parallel(true)
	tw.tween_property(self, "modulate:a", 0.0, 0.18)
	tw.tween_property(self, "scale", Vector2(0.92, 0.92), 0.18)\
		.set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN)
	tw.tween_property(self, "position", pos_final + Vector2(0, 20), 0.18)\
		.set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN)
	await tw.finished
	queue_free()
