extends Node2D

const DURACAO_DIA: float = 30
const DURACAO_NOITE: float = 45
const CENA_INFECTADO = preload("res://entidades/infectado/infectado.tscn")

var tempo_decorrido: float = 0.0
var fase: String = "dia"
var dia_atual: int = 1

@onready var iluminacao: CanvasModulate = $Iluminacao
@onready var relogio: Label = $HUD/Relogio
@onready var area_casa: Area2D = $AreaCasa
@onready var jogador: CharacterBody2D = $Jogador
@onready var pontos_de_surgimento: Array = [$Spawn1, $Spawn2, $Spawn3, $Spawn4]

func criar_infectados(quantidade:int) -> void:
	pontos_de_surgimento.shuffle()
	
	for i in range(quantidade):
		var infectado = CENA_INFECTADO.instantiate()
		infectado.global_position = pontos_de_surgimento[i].global_position
		infectado.alvo = jogador
		$Infectados.add_child(infectado)

func _process(delta: float) -> void:
	tempo_decorrido += delta
	
	if fase == "dia" and tempo_decorrido > DURACAO_DIA:
		fase = "noite"
		tempo_decorrido = 0.0
		iluminacao.color = Color(0.17, 0.2, 0.33)
		if not area_casa.overlaps_body(jogador):
			get_tree().change_scene_to_file("res://telas/derrota.tscn")
		else:
			criar_infectados(dia_atual + 1)
	elif fase == "noite" and tempo_decorrido > DURACAO_NOITE:
		fase = "dia"
		tempo_decorrido = 0.0
		dia_atual = dia_atual + 1
		if dia_atual > 3:
			get_tree().change_scene_to_file("res://telas/vitoria.tscn")
		iluminacao.color = Color(1.0, 1.0, 1.0, 1.0)
		print("amanheceu, dia ", dia_atual)
		
		for zumbi in $Infectados.get_children():
			zumbi.queue_free()
		
	var tempo_falta: float = 0.0
	
	if fase == "dia":
		tempo_falta = DURACAO_DIA - tempo_decorrido
	else:
		tempo_falta = DURACAO_NOITE - tempo_decorrido
	
	relogio.text = "Dia " + str(dia_atual) + " - " + fase + " - " + str(int(tempo_falta)) + "s"
		
