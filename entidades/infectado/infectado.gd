extends CharacterBody2D

@export var velocidade: float = 40.0
@export var alvo: Node2D

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

func _physics_process(_delta: float) -> void:
	if alvo == null:
		return
		
	var direcao: Vector2 = Vector2(alvo.global_position - global_position).normalized()
	velocity = direcao * velocidade
	
	move_and_slide()
	
	var lado: String = "down"
	
	if abs(direcao.x) >= abs(direcao.y):
		if direcao.x > 0:
			lado = "right"
		else: 
			lado = "left"
	else:
		if direcao.y > 0:
			lado = "down"
		else:
			lado = "up"
		
	sprite.play("walk_" + lado)
		
	if global_position.distance_to(alvo.global_position) < 12:
		get_tree().change_scene_to_file("res://telas/derrota.tscn")
	
	
	
	
