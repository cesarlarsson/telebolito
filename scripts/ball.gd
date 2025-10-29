extends CharacterBody2D
class_name Ball

var speed = 0
var direction = Vector2.ZERO
var is_moving = false
# ¡Asegúrate de que estas rutas sean correctas!
@onready var wall_1: StaticBody2D = $"../wall1" 
@onready var wall_2: StaticBody2D = $"../wall2"
@onready var audio_stream_player: AudioStreamPlayer = $"../AudioStreamPlayer"
@onready var raqueta_1: CharacterBody2D = $"../raqueta1"
@onready var timer: Timer = $"../Timer"

func _ready():
	randomize()
	reset_ball()

func reset_ball():
	timer.stop()
	print(raqueta_1.position.x)
	if raqueta_1.position.x > 40:
		print("Cambio")
	speed = 1650
	# Es mejor que 'direction' sea una magnitud fija para el rebote
	direction = Vector2([-1,1][randi()%2], [-1,1][randi()%2]).normalized() 
	is_moving = true;
	
func _physics_process(delta: float) -> void:
	if is_moving:
		var motion = direction * speed * delta
		var collide = move_and_collide(motion,false)
		
		if collide != null:
			var objeto_colisionado = collide.get_collider()
			audio_stream_player.play()
			if is_instance_valid(objeto_colisionado):
				print("¡Colisión detectada con el objeto:", objeto_colisionado.name)
				direction = direction.bounce(collide.get_normal())
				# ✅ COMPARACIÓN CORREGIDA: Compara el 'collider' con el nodo.
				if objeto_colisionado == wall_1:
					print("arriba")
					# Para un rebote típico, usa el vector normal
					#direction = direction.bounce(collide.get_normal())
				
				if objeto_colisionado == wall_2:
					print("abajo")
					# Para un rebote típico, usa el vector normal
					#direction = direction.bounce(collide.get_normal())
				
			# Nota: Si estás haciendo una mecánica de "pelota", 
			# es mejor usar el rebote (bounce) del vector 'direction'
			# usando collide.normal, como se muestra en los bloques if.
