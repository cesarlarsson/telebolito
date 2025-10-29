extends CharacterBody2D

var speed = 400
@onready var ball: CharacterBody2D = $"../ball"

func _physics_process(delta: float) -> void:
	var direccion = Vector2.ZERO
	if Input.is_action_pressed("ui_up"):
		direccion.y -=1
	if Input.is_action_pressed("ui_down"):
		direccion.y +=1
	direccion=direccion.normalized()
	velocity=direccion*speed
	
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
