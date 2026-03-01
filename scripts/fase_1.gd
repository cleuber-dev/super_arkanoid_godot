extends Node2D

func checar_bloco():
	for group in get_children():
		for child in group.get_children():
			if child.name.contains("Bloco"):
				return true
	passa_fase()

func passa_fase():
	GameGerenciador.game_iniciar = false
	GameGerenciador.mudar_fase()
	
