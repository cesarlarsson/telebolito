extends CharacterBody2D

var speed = 300
@onready var ball: CharacterBody2D = $"../ball" # Asumo que esta ruta es correcta

func _ready():
	pass

func _physics_process(delta):
	var direction = Vector2(0, _get_direction())
		
	velocity = direction * speed
			# Guarda la posición antes de mover
	var previous_position = global_position
	# Asignar a velocity (¡importante!)
	   # Llamar sin parámetros
	move_and_slide()
	# Si hay colisión con la pelota, restaura la posición
	for i in get_slide_collision_count():
		var collision = get_slide_collision(i)
		if collision.get_collider() == ball:
			global_position = previous_position
			break
	
# La función de dirección utiliza global_position para mayor robustez
func _get_direction():
	# Usar global_position asegura que las coordenadas sean absolutas en la pantalla
	var ball_y = ball.global_position.y
	var self_y = global_position.y
	
	# Si la diferencia es grande, nos movemos
	if abs(ball_y - self_y) > 25:
		
		# Si la bola.y es MAYOR que raqueta.y, la bola está ABAJO en la pantalla.
		if ball_y > self_y:
			return 1 # Devuelve 1 (movimiento hacia ABAJO)
		
		# Si la bola.y es MENOR que raqueta.y, la bola está ARRIBA en la pantalla.
		else:
			return -1 # Devuelve -1 (movimiento hacia ARRIBA)
			
	else:
		# Dentro de la zona muerta (margen 25), nos detenemos
		return 0
