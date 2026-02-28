extends Node

var game_iniciar: bool = false
var vidas: int = 5
var pontos: int = 0
var recorde: int = 0
var fase_atual = 1
var quant_fases = 3

signal item_coletado # cria um sinal

func add_pontos(valor):
	pontos = pontos + valor
	
func res_pontos():
	pontos = 0
	
func upd_recorde():
	if(pontos > recorde):
		recorde = pontos

func res_vidas():
	vidas = 5

func mudar_fase():
	if fase_atual < quant_fases:
		fase_atual += 1
		var pasta_fase = "res://Scenes/fase_" + str(fase_atual) + ".tscn"
		get_tree().change_scene_to_file(pasta_fase)
	else:
		print("Você venceu o game!")
