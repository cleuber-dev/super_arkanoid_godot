extends CharacterBody2D

@export var y_velocidade = -300
@export var angulo = [-200,-250,250,300]
@export var probabilidade_item = 0.25 # 25% chance de achar item
@export var cena_item = preload("res://Scenes/item.tscn")
@onready var tempo_item: Timer = $TempoItem
@onready var audio_colisao: AudioStreamPlayer2D = $AudioColisao

func _physics_process(delta):
	if Input.is_action_just_pressed("mov_inicio") and GameGerenciador.game_iniciar == false:
		play_game()
	if GameGerenciador.game_iniciar == true:
		var colisao = move_and_collide(velocity*delta)
		if colisao != null:
			audio_colisao.play()
			velocity = velocity.bounce(colisao.get_normal()) # define comportamento após colisãoo
			var colisao_objeto = colisao.get_collider() # qual objeto está colidindo
			if "Bloco" in colisao_objeto.name:
				var destruir: bool = colisao_objeto._recebe_dano()
				if destruir:
					GameGerenciador.add_pontos(10)
					spaw_item(colisao.get_position())
func play_game():
	GameGerenciador.game_iniciar = true
	velocity = Vector2(angulo.pick_random(),y_velocidade)
	
func spaw_item(position_item : Vector2):
	if randf() < probabilidade_item:
		if tempo_item.is_stopped():
			
			var item = cena_item.instantiate()
			item.position = position_item
			get_parent().add_child(item)
			tempo_item.start()

func resetar_posicao():
	var jogador = get_parent().get_node("Jogador")
	position = jogador.position + Vector2(0,30)
	GameGerenciador.game_iniciar = false
