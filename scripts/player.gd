extends CharacterBody2D

## Placeholder player controller for the workshop.
## Replace the code-drawn capsule with a CC0 sprite or a rigged 3D character export.

const MOVE_SPEED := 360.0
const JUMP_VELOCITY := -760.0
const GRAVITY := 1900.0

var facing := 1.0
var visual: Polygon2D


func _ready() -> void:
	visual = Polygon2D.new()
	visual.polygon = PackedVector2Array([
		Vector2(-24.0, 0.0), Vector2(-18.0, -92.0), Vector2(0.0, -126.0),
		Vector2(18.0, -92.0), Vector2(24.0, 0.0),
	])
	visual.color = Color(0.95, 0.28, 0.55)
	add_child(visual)

	var shape := CollisionShape2D.new()
	var capsule := CapsuleShape2D.new()
	capsule.radius = 24.0
	capsule.height = 126.0
	shape.shape = capsule
	shape.position = Vector2(0.0, -63.0)
	add_child(shape)


func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y += GRAVITY * delta

	var direction := Input.get_axis("ui_left", "ui_right")
	if Input.is_key_pressed(KEY_A):
		direction -= 1.0
	if Input.is_key_pressed(KEY_D):
		direction += 1.0
	direction = clampf(direction, -1.0, 1.0)
	velocity.x = direction * MOVE_SPEED

	if not is_zero_approx(direction):
		facing = signf(direction)
		visual.scale.x = facing

	if is_on_floor() and (Input.is_key_pressed(KEY_SPACE) or Input.is_key_pressed(KEY_W)):
		velocity.y = JUMP_VELOCITY

	move_and_slide()
