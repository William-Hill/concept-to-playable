extends CharacterBody2D

## Player movement module. Replace children of this scene to change the art.
## Keep movement behavior here unless a second player type needs a new adapter.

const MOVE_SPEED := 360.0
const JUMP_VELOCITY := -760.0
const GRAVITY := 1900.0

var facing := 1.0

@onready var visual_root: Node2D = $VisualRoot
@onready var facing_marker: Node2D = $FacingMarker


func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y += GRAVITY * delta

	var direction := Input.get_axis("move_left", "move_right")
	velocity.x = direction * MOVE_SPEED

	if not is_zero_approx(direction):
		facing = signf(direction)
		visual_root.scale.x = facing
		facing_marker.scale.x = facing

	if is_on_floor() and Input.is_action_just_pressed("jump"):
		velocity.y = JUMP_VELOCITY

	move_and_slide()
