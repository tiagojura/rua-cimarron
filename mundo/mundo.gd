extends Node2D

const DURACAO_DIA: float = 20
const DURACAO_NOITE: float = 15

var tempo_decorrido: float = 0.0
var fase: String = "dia"
var dia_atual: int = 1

@onready var iluminacao: CanvasModulate = $Iluminacao

func _process(delta: float) -> void:
	tempo_decorrido += delta
	
	if fase == "dia" and tempo_decorrido > DURACAO_DIA:
		fase = "noite"
		tempo_decorrido = 0.0
		iluminacao.color = Color(0.17, 0.2, 0.33)
		print("anoiteceu")
	elif fase == "noite" and tempo_decorrido > DURACAO_NOITE:
		fase = "dia"
		tempo_decorrido = 0.0
		dia_atual = dia_atual + 1
		iluminacao.color = Color(1.0, 1.0, 1.0, 1.0)
		print("amanheceu, dia", dia_atual)
		
