extends CharacterBody2D
@export var speed: int

func _physics_process(_delta: float) -> void:
	process_inputs()
	move_and_slide()

# genero movimiento - del personaje
func process_inputs():
	#Vector2 con la dirección pulsada, mide 1 también en diagonal
	var direction := Input.get_vector("left","right","up","down")
	velocity = direction * speed
