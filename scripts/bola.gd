extends CharacterBody2D

@export var y_velocidade = -250
@export var angulo = [-200,-250,250,300]

func _physics_process(delta):
	if Input.is_action_just_pressed("mov_inicio") and GameGerenciador.game_iniciar == false:
		play_game()
	if GameGerenciador.game_iniciar == true:
		var colisao = move_and_collide(velocity*delta)
		if colisao != null:
			velocity = velocity.bounce(colisao.get_normal()) # define comportamento após colisãoo
			var colisao_objeto = colisao.get_collider() # qual objeto está colidindo
			if "Bloco" in colisao_objeto.name:
				colisao_objeto.queue_free() # remove um nó da cena (bloco)
		
func play_game():
	GameGerenciador.game_iniciar = true
	velocity = Vector2(angulo.pick_random(),y_velocidade)
