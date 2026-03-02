extends CharacterBody2D

@export var velocidade = 400 # velocidade do player
@onready var iniciar_tiro: Timer = $IniciarTiro
@onready var audio_tiro: AudioStreamPlayer2D = $AudioTiro
var cena_bala = preload("res://Scenes/bala.tscn")
var max_bala: int = 10
var quant_bala: int = 0

func _ready():
	GameGerenciador.item_coletado.connect(ativar_tiro)
	
func _physics_process(delta):
	 # ação quando pressiona tecla
	velocity.x = 0
	if Input.is_action_pressed("mov_esquerda") and GameGerenciador.game_iniciar == true:  
		velocity = Vector2(-velocidade,0) # velocidade movimento em x e y
	if Input.is_action_pressed("mov_direita") and GameGerenciador.game_iniciar == true:
		velocity = Vector2(velocidade,0)
		
	move_and_collide(velocity * delta) # move o objeto e detecta colisões

func ativar_tiro():
	audio_tiro.play()
	var tiro_central = cena_bala.instantiate()
	get_parent().add_child(tiro_central)
	tiro_central.global_position.x = global_position.x
	tiro_central.global_position.y = global_position.y -50
	quant_bala += 1
	if (quant_bala < max_bala):
		iniciar_tiro.start()
	else:
		iniciar_tiro.stop()
		quant_bala = 0

func _on_iniciar_tiro_novamente():
	ativar_tiro()
