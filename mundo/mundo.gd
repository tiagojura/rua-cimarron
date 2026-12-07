extends Node2D

const DURACAO_DIA: float = 20
const DURACAO_NOITE: float = 15

var tempo_decorrido: float = 0.0
var fase: String = "dia"
var dia_atual: int = 2

@onready var iluminacao: CanvasModulate = $Iluminacao
@onready var relogio: Label = $HUD/Relogio
@onready var areaCasa: Area2D = $AreaCasa
@onready var jogador: CharacterBody2D = $Jogador

func _process(delta: float) -> void:
	tempo_decorrido += delta
	
	if fase == "dia" and tempo_decorrido > DURACAO_DIA:
		fase = "noite"
		tempo_decorrido = 0.0
		iluminacao.color = Color(0.17, 0.2, 0.33)
		if not areaCasa.overlaps_body(jogador):
			get_tree().change_scene_to_file("res://telas/Derrota.tscn")
	elif fase == "noite" and tempo_decorrido > DURACAO_NOITE:
		fase = "dia"
		tempo_decorrido = 0.0
		dia_atual = dia_atual + 1
		if dia_atual > 3:
			get_tree().change_scene_to_file("res://telas/vitoria.tscn")
		iluminacao.color = Color(1.0, 1.0, 1.0, 1.0)
		print("amanheceu, dia ", dia_atual)
		
	var tempo_falta: float = 0.0
	
	if fase == "dia":
		tempo_falta = DURACAO_DIA - tempo_decorrido
		relogio.text = "Dia " + str(dia_atual) + " - " + fase + " - " + str(int(tempo_falta)) + "s"
	else:
		tempo_falta = DURACAO_NOITE - tempo_decorrido
		relogio.text = "Dia " + str(dia_atual) + " - " + fase + " - " + str(int(tempo_falta)) + "s"
		
