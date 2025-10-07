extends Camera2D
@export var max_dist: int
@onready var player = $".." as Player
@onready var anim = $AnimationPlayer
func _process(delta: float) -> void:
	var mouse = get_local_mouse_position()
	var mousePos = Vector2(clamp(mouse.x, -max_dist, max_dist), clamp(mouse.y, -max_dist, max_dist))
	
	position = lerp(position, mousePos, 5 * delta)
