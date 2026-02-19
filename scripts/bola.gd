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
			
		
func play_game():
	GameGerenciador.game_iniciar = true
	velocity = Vector2(angulo.pick_random(),y_velocidade)
