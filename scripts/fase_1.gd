extends Node2D

func checar_bloco():
	for group in get_children():
		for child in group.get_children():
			if child.name.contains("Bloco"):
				print("Existem blocos!")
				return true
	print("Nenhum bloco")
	passa_fase()

func passa_fase():
	GameGerenciador.game_iniciar = false
	GameGerenciador.mudar_fase()
	
