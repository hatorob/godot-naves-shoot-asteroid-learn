extends CharacterBody2D
@export var speed: float
@export var acceleration: float
@onready var turbine: Sprite2D = $Turbine

func _physics_process(_delta: float) -> void:
	process_inputs(_delta)
	move_and_slide()
	turbine.visible = velocity.length() > 0

# genero movimiento - del personaje
func process_inputs(delta):
	#Vector2 con la dirección pulsada, mide 1 también en diagonal
	var direction := Input.get_vector("left","right","up","down")
	#velocity = direction * speed
	# con aceleracion
	velocity = velocity.move_toward(direction * speed, acceleration * delta)
