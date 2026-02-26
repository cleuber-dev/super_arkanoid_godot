extends Control

@onready var texto_pontos: Label = $TextoPontos
@onready var texto_recorde: Label = $TextoRecorde
@onready var texto_vidas: Label = $TextoVidas

func _process(delta):
	texto_pontos.text = "Pontos: "+ str(GameGerenciador.pontos)
	texto_recorde.text = "Recorde: "+ str(GameGerenciador.recorde)
	texto_vidas.text = "Vidas: "+ str(GameGerenciador.vidas)	
