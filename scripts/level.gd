extends Node2D
@onready var ball: CharacterBody2D = $ball

var PlayerScore = 0
var OponenteScore = 0
const PADDLE_SPEED : int = 500
@onready var marcardor: Label = $score/Marcardor
@onready var marcardor_oponente: Label = $score/MarcardorOponente
@onready var timer: Timer = $Timer
@onready var court: Node2D = $court
@onready var goal_sound: AudioStreamPlayer = $goalSound

func _ready() -> void:
	_restart_game()

func _process(delta: float):
	marcardor.text = str(PlayerScore)
	marcardor_oponente.text = str(OponenteScore)

func _restart_game():
	ball.is_moving= false;
	ball.direction = Vector2.ZERO
	ball.position = Vector2(1280/2,720/2)
	timer.start()


func _on_arco_1_body_entered(body: Node2D) -> void:
	if body is Ball:
		PlayerScore += 1	
		goal_sound.play()
		_restart_game()# Replace with function body.


func _on_arco_2_body_entered(body: Node2D) -> void:
	if body is Ball:
		OponenteScore+=1
		goal_sound.play()
		_restart_game()# Replace with function body


func _on_timer_timeout() -> void:
	ball.reset_ball()
