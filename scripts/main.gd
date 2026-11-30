extends Node2D

## Workshop stage builder. The starter is intentionally small: concept, character,
## movement, and web export are the learning gaps.

const STAGE_WIDTH := 2800.0
const GROUND_Y := 610.0

var player: CharacterBody2D
var status_label: Label


func _ready() -> void:
	_build_background()
	_build_stage()
	player = _build_player()
	_build_camera(player)
	_build_hud()
	if "--smoke-test" in OS.get_cmdline_user_args():
		await _run_smoke_test()


func _run_smoke_test() -> void:
	for index in range(30):
		await get_tree().physics_frame
	var start_x := player.global_position.x
	Input.action_press("move_right")
	for index in range(30):
		await get_tree().physics_frame
	Input.action_release("move_right")
	var moved := player.global_position.x > start_x + 20.0

	var floor_before_jump := player.is_on_floor()
	var start_y := player.global_position.y
	Input.action_press("jump")
	await get_tree().physics_frame
	Input.action_release("jump")
	for index in range(6):
		await get_tree().physics_frame
	var jumped := player.global_position.y < start_y - 5.0

	print(
		"SMOKE player_exists=", player != null,
		" camera_exists=", player.get_node_or_null("Camera2D") != null,
		" floor=", floor_before_jump,
		" moved=", moved,
		" jumped=", jumped
	)
	get_tree().quit()


func _build_background() -> void:
	var sky := ColorRect.new()
	sky.color = Color(0.07, 0.10, 0.16)
	sky.size = Vector2(1280.0, 720.0)
	add_child(sky)

	var sun := Polygon2D.new()
	var points := PackedVector2Array()
	for index in range(32):
		var angle := TAU * float(index) / 32.0
		points.append(Vector2(cos(angle), sin(angle)) * 84.0)
	sun.polygon = points
	sun.color = Color(1.0, 0.72, 0.28)
	sun.position = Vector2(1010.0, 138.0)
	add_child(sun)


func _build_stage() -> void:
	_add_block(Vector2(STAGE_WIDTH * 0.5, GROUND_Y + 44.0), Vector2(STAGE_WIDTH, 88.0), Color(0.13, 0.19, 0.19))
	_add_block(Vector2(820.0, 470.0), Vector2(260.0, 28.0), Color(0.20, 0.32, 0.31))
	_add_block(Vector2(1320.0, 370.0), Vector2(240.0, 28.0), Color(0.20, 0.32, 0.31))
	_add_block(Vector2(1880.0, 470.0), Vector2(300.0, 28.0), Color(0.20, 0.32, 0.31))


func _add_block(center: Vector2, size: Vector2, color: Color) -> void:
	var body := StaticBody2D.new()
	body.position = center
	add_child(body)

	var shape := CollisionShape2D.new()
	var rectangle := RectangleShape2D.new()
	rectangle.size = size
	shape.shape = rectangle
	body.add_child(shape)

	var visual := Polygon2D.new()
	var half := size * 0.5
	visual.polygon = PackedVector2Array([
		Vector2(-half.x, -half.y), Vector2(half.x, -half.y),
		Vector2(half.x, half.y), Vector2(-half.x, half.y),
	])
	visual.color = color
	body.add_child(visual)


func _build_player() -> CharacterBody2D:
	var instance: CharacterBody2D = preload("res://scenes/player.tscn").instantiate()
	instance.name = "Player"
	instance.position = Vector2(240.0, GROUND_Y - 8.0)
	add_child(instance)
	return instance


func _build_camera(target: Node2D) -> void:
	var camera := Camera2D.new()
	camera.name = "Camera2D"
	camera.limit_left = 0
	camera.limit_right = int(STAGE_WIDTH)
	camera.limit_top = 0
	camera.limit_bottom = 720
	camera.position_smoothing_enabled = true
	camera.position_smoothing_speed = 6.0
	target.add_child(camera)
	camera.make_current()


func _build_hud() -> void:
	var layer := CanvasLayer.new()
	add_child(layer)
	status_label = Label.new()
	status_label.text = "Concept to Playable starter — move with A/D or arrows, jump with W or Space"
	status_label.position = Vector2(20.0, 16.0)
	layer.add_child(status_label)
