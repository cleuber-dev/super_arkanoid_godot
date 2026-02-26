extends Node

var game_iniciar: bool = false
var vidas: int = 5
var pontos: int = 0
var recorde: int = 0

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
