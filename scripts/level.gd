extends Node2D
@onready var ball: CharacterBody2D = $ball

var PlayerScore = 0
var OponenteScore = 0
var GameRunning = false
const PADDLE_SPEED : int = 500
@onready var marcardor: Label = $score/Marcardor
@onready var marcardor_oponente: Label = $score/MarcardorOponente
@onready var timer: Timer = $Timer
@onready var court: Node2D = $court
@onready var goal_sound: AudioStreamPlayer = $goalSound
@onready var label: Label = $CanvasLayer/Label
@onready var player: StaticBody2D = $Player
@onready var ai_player: StaticBody2D = $"AI Player"



func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	# Configurar los nodos que deben pausarse
	ball.process_mode = Node.PROCESS_MODE_PAUSABLE
	player.process_mode = Node.PROCESS_MODE_PAUSABLE  
	ai_player.process_mode = Node.PROCESS_MODE_PAUSABLE  

func _input(event):
	# Usar _unhandled_input es mejor, pero aquí está la solución con _input
	# Verificar si es el evento de presionar la tecla (no mantenerla presionada)
	if event.is_action_pressed("ui_select") or (event is InputEventKey and event.pressed and event.keycode == KEY_SPACE and not event.echo):
		print("Espacio presionado")
		print("Pausado:", get_tree().paused)
		
		if !GameRunning:
			GameRunning = true 
			_restart_game()
			label.hide()
		elif get_tree().paused:  # Si está pausado, despausar
			get_tree().paused = false
			label.hide()
		else:  # Si está corriendo, pausar
			get_tree().paused = true
			label.show()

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
