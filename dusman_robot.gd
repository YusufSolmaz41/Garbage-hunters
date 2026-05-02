extends CharacterBody2D

var hiz = 60.0
var yon = 1 
var yercekimi = 800

@onready var sprite = $AnimatedSprite2D
@onready var ray = $RayCast2D

func _physics_process(delta):
	if not is_on_floor():
		velocity.y += yercekimi * delta
	
	velocity.x = yon * hiz
	
	if is_on_floor():
		if is_on_wall() or not ray.is_colliding():
			yon *= -1
			sprite.flip_h = (yon == -1)
			ray.position.x = 20 * yon # Titremeyi engellemek için uzağa attık
	
	sprite.play("walk")
	move_and_slide()
