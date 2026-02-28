extends StaticBody2D

@export var resistencia_blocos = 1
@onready var nome_sprite = get_node("Sprite2D")

func _recebe_dano() -> bool:
	resistencia_blocos -= 1
	if resistencia_blocos <= 0:
		get_parent().get_parent().call_deferred("checar_bloco")
		get_parent().remove_child(self) # remove da estrutura
		queue_free() # remove da memória
		return true
	else:
		_dano_recebido()
		return false

func _dano_recebido():
	nome_sprite.texture = preload("res://sprites/GrayBlockCracked.png") 
	
