extends CharacterBody2D

@export var velocidade_queda = 90
@export var velocidade_rotacao = 70

func _physics_process(delta):
	velocity.y = velocidade_queda
	rotation_degrees += velocidade_rotacao * delta
	var colisao = move_and_collide(velocity * delta)
	if colisao != null:
		var colisao_objeto = colisao.get_collider()
		if colisao_objeto.name == "Jogador":
			GameGerenciador.item_coletado.emit()
			queue_free()
		
		
