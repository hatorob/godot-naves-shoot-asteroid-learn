extends CharacterBody2D
@export var speed: float
@export var acceleration: float
@export var laser_scene: PackedScene
@onready var turbine: Sprite2D = $Turbine
@onready var shoot_cooldown: Timer = $ShootCoolDown


func _physics_process(_delta: float) -> void:
	process_inputs(_delta)
	move_and_slide()
	turbine.visible = velocity.length() > 0
	# Agrego disparos
	if Input.is_action_pressed("shoot") and shoot_cooldown.is_stopped():
		shoot()
		shoot_cooldown.start()

# genero movimiento - del personaje
func process_inputs(delta):
	#Vector2 con la dirección pulsada, mide 1 también en diagonal
	var direction := Input.get_vector("left","right","up","down")
	#velocity = direction * speed
	# con aceleracion
	velocity = velocity.move_toward(direction * speed, acceleration * delta)

# creo el laser
func shoot():
	var laser: Node2D = laser_scene.instantiate()
	laser.global_position = $Muzzle.global_position
	add_sibling(laser)
	
