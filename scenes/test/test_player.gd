extends CharacterBody2D

@export var speed_test: int


func _physics_process(delta: float) -> void:
	process_inputs()
	move_and_slide()
	
func process_inputs():
	var direction := Input.get_vector("left","right","up","down")
	velocity = direction * speed_test
