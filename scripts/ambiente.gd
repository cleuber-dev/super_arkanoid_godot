extends Node2D

@onready var tempo_reniciar: Timer = $TempoReniciar

func _on_zona_perigo_body_entered(body: Node2D):
	if body.name == "Bola":
		tempo_reniciar.start()
	else:
		body.queue_free() # destroí o objeto ao sair da cena

func _on_tempo_reniciar_timeout():
	GameGerenciador.game_iniciar = false
	get_tree().reload_current_scene() # reinicia a cena
