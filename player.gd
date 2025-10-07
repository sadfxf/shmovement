extends CharacterBody2D
class_name Player

@onready var playerSprite = $playersprite
@onready var body = $playersprite/body
@export var maxspeed = 150
const accel = 5
const friction = 8

func mouse(delta):
	var mousePos = position - get_global_mouse_position()
	var rotationAngle = atan2(-mousePos.y, -mousePos.x)
	playerSprite.rotation = lerp_angle(playerSprite.rotation, rotationAngle, 5*delta)

func movement(delta):
	var inputVar = Input.get_vector("walkLeft","walkRight","walkUp","walkDown").normalized()
	var lerpWeight = delta * (accel if inputVar else friction)
	velocity = lerp(velocity,inputVar * maxspeed, lerpWeight)
	
	if inputVar:
		body.play("walk")
		body.speed_scale = (velocity / maxspeed).distance_to(Vector2.ZERO)
	else:
		body.pause()

func _physics_process(delta: float) -> void:
	mouse(delta)
	movement(delta)
	move_and_slide()
