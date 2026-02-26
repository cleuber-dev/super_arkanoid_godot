extends Area2D

@export var velocidade = 300

func _physics_process(delta):
	global_position.y -= delta * velocidade


func _on_body_entered(body):
	body.queue_free()
	GameGerenciador.add_pontos(5)
	queue_free()
