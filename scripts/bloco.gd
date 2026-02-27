extends StaticBody2D

@export var resistencia_blocos = 1
@onready var nome_sprite = get_node("Sprite2D")

func _recebe_dano() -> bool:
	resistencia_blocos -= 1
	if resistencia_blocos <= 0:
		queue_free()
		return true
	else:
		_dano_recebido()
		return false

func _dano_recebido():
	nome_sprite.texture = preload("res://sprites/GrayBlockCracked.png") 
	
