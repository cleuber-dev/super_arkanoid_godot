extends Node2D

@onready var tempo_reniciar: Timer = $TempoReniciar
@onready var audio_zona: AudioStreamPlayer2D = $AudioZona

func _on_zona_perigo_body_entered(body: Node2D):
	if body.name == "Bola":
		audio_zona.play()
		if GameGerenciador.vidas > 1:
			GameGerenciador.vidas -= 1
			body.resetar_posicao()		
		else:
			GameGerenciador.vidas = 0
			GameGerenciador.upd_recorde()
			tempo_reniciar.start()
	else:
		body.queue_free() # destroí o objeto ao sair da cena

func _on_tempo_reniciar_timeout():
	GameGerenciador.res_vidas()
	GameGerenciador.res_pontos()
	GameGerenciador.game_iniciar = false
	GameGerenciador.fase_atual = 0
	GameGerenciador.mudar_fase()
	
	# get_tree().reload_current_scene() reinicia a cena
