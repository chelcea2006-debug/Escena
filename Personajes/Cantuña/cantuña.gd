extends CharacterBody2D

@export var velocidad: float = 80.0

@onready var animacion: AnimatedSprite2D = $AnimatedSprite2D

func _physics_process(_delta: float) -> void:
	var direccion := Input.get_vector("mover_izquierda", "mover_derecha", "mover_arriba", "mover_abajo")
	
	velocity = direccion * velocidad
	move_and_slide()
	
	if direccion == Vector2.ZERO:
		animacion.play("Cantuña_Quieto")
	elif abs(direccion.x) > abs(direccion.y):
		animacion.play("Cantuña_Corre")
		# Voltea el sprite horizontalmente si va hacia la izquierda (A)
		animacion.flip_h = direccion.x < 0
	else:
		animacion.flip_h = false
		if direccion.y > 0:
			animacion.play("Cantuña_Abajo")
		else:
			animacion.play("Cantuña_Arriba")
