extends CharacterBody2D

@export var speed = 150.0


func _physics_process(_delta):
	var direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = direction * speed

	move_and_slide()
	
	#So the character faces foward in the direction its going
	if direction != Vector2.ZERO:
		$Sprite2D.rotation = direction.angle() + PI / 2
