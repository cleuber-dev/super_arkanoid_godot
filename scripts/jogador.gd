extends CharacterBody2D

@export var velocidade = 400 # velocidade do player

func _physics_process(delta):
	 # ação quando pressiona tecla
	velocity.x = 0
	if Input.is_action_pressed("mov_esquerda") and GameGerenciador.game_iniciar == true:  
		velocity = Vector2(-velocidade,0) # velocidade movimento em x e y
	if Input.is_action_pressed("mov_direita") and GameGerenciador.game_iniciar == true:
		velocity = Vector2(velocidade,0)
		
	move_and_collide(velocity * delta) # move o objeto e detecta colisões
