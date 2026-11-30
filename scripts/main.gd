extends Node2D

## Workshop stage builder. The base game has movement, pickups, hazards, and a goal.
## Character creation and mechanic tuning are the learning gaps.

const STAGE_WIDTH := 2800.0
const GROUND_Y := 610.0
const PICKUP_COUNT := 3

var player: CharacterBody2D
var status_label: Label
var pickups: Array[Area2D] = []
var hazards: Array[Area2D] = []
var goal_area: Area2D
var goal_visual: Polygon2D
var collected_count := 0
var game_finished := false
var spawn_position := Vector2.ZERO


func _ready() -> void:
	_build_background()
	_build_stage()
	player = _build_player()
	spawn_position = player.global_position
	_build_pickups()
	_build_hazards()
	_build_goal()
	_build_camera(player)
	_build_hud()
	_update_hud()
	if "--smoke-test" in OS.get_cmdline_user_args():
		await _run_smoke_test()


func _run_smoke_test() -> void:
	for index in range(30):
		await get_tree().physics_frame

	var normal_start_x := player.global_position.x
	Input.action_press("move_right")
	for index in range(30):
		await get_tree().physics_frame
	Input.action_release("move_right")
	var normal_distance := player.global_position.x - normal_start_x

	var sprint_start_x := player.global_position.x
	Input.action_press("sprint")
	Input.action_press("move_right")
	for index in range(30):
		await get_tree().physics_frame
	Input.action_release("move_right")
	Input.action_release("sprint")
	var sprint_distance := player.global_position.x - sprint_start_x
	var moved := normal_distance > 20.0
	var sprinted := sprint_distance > normal_distance * 1.15

	var floor_before_jump := player.is_on_floor()
	var start_y := player.global_position.y
	Input.action_press("jump")
	await get_tree().physics_frame
	Input.action_release("jump")
	for index in range(6):
		await get_tree().physics_frame
	var jumped := player.global_position.y < start_y - 5.0

	for pickup in pickups:
		player.global_position = pickup.global_position
		await get_tree().physics_frame
		await get_tree().physics_frame
	var collected := collected_count == PICKUP_COUNT

	player.global_position = goal_area.global_position
	await get_tree().physics_frame
	await get_tree().physics_frame
	var finished := game_finished

	player.global_position = hazards[0].global_position
	await get_tree().physics_frame
	await get_tree().physics_frame
	var reset := player.global_position.distance_to(spawn_position) < 5.0

	print(
		"SMOKE player_exists=", player != null,
		" camera_exists=", player.get_node_or_null("Camera2D") != null,
		" floor=", floor_before_jump,
		" moved=", moved,
		" sprinted=", sprinted,
		" jumped=", jumped,
		" collected=", collected,
		" finished=", finished,
		" reset=", reset
	)
	get_tree().quit()


func _build_background() -> void:
	var sky := ColorRect.new()
	sky.color = Color(0.07, 0.10, 0.16)
	sky.size = Vector2(1280.0, 720.0)
	add_child(sky)

	var sun := Polygon2D.new()
	sun.polygon = _circle_points(84.0, 32)
	sun.color = Color(1.0, 0.72, 0.28)
	sun.position = Vector2(1010.0, 138.0)
	add_child(sun)


func _build_stage() -> void:
	_add_block(Vector2(STAGE_WIDTH * 0.5, GROUND_Y + 44.0), Vector2(STAGE_WIDTH, 88.0), Color(0.13, 0.19, 0.19))
	_add_block(Vector2(820.0, 500.0), Vector2(260.0, 28.0), Color(0.20, 0.32, 0.31))
	_add_block(Vector2(1320.0, 400.0), Vector2(240.0, 28.0), Color(0.20, 0.32, 0.31))
	_add_block(Vector2(1880.0, 490.0), Vector2(300.0, 28.0), Color(0.20, 0.32, 0.31))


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


func _build_pickups() -> void:
	var positions := [
		Vector2(690.0, 548.0),
		Vector2(820.0, 445.0),
		Vector2(1320.0, 345.0),
	]
	for position in positions:
		var pickup := Area2D.new()
		pickup.name = "Spark"
		pickup.position = position
		add_child(pickup)

		var shape := CollisionShape2D.new()
		var circle := CircleShape2D.new()
		circle.radius = 24.0
		shape.shape = circle
		pickup.add_child(shape)

		var visual := Polygon2D.new()
		visual.polygon = _circle_points(17.0, 7)
		visual.color = Color(0.36, 0.88, 0.70)
		pickup.add_child(visual)

		pickup.body_entered.connect(_on_pickup_body_entered.bind(pickup))
		pickups.append(pickup)


func _build_hazards() -> void:
	for x_position in [1080.0, 1700.0]:
		var hazard := Area2D.new()
		hazard.name = "Hazard"
		hazard.position = Vector2(x_position, GROUND_Y - 8.0)
		add_child(hazard)

		var shape := CollisionShape2D.new()
		var rectangle := RectangleShape2D.new()
		rectangle.size = Vector2(78.0, 34.0)
		shape.shape = rectangle
		hazard.add_child(shape)

		var visual := Polygon2D.new()
		visual.polygon = PackedVector2Array([
			Vector2(-39.0, 17.0), Vector2(-20.0, -17.0), Vector2(0.0, 17.0),
			Vector2(20.0, -17.0), Vector2(39.0, 17.0),
		])
		visual.color = Color(0.88, 0.20, 0.16)
		hazard.add_child(visual)

		hazard.body_entered.connect(_on_hazard_body_entered)
		hazards.append(hazard)


func _build_goal() -> void:
	goal_area = Area2D.new()
	goal_area.name = "Goal"
	goal_area.position = Vector2(2610.0, GROUND_Y - 72.0)
	add_child(goal_area)

	var shape := CollisionShape2D.new()
	var rectangle := RectangleShape2D.new()
	rectangle.size = Vector2(90.0, 144.0)
	shape.shape = rectangle
	goal_area.add_child(shape)

	goal_visual = Polygon2D.new()
	goal_visual.polygon = PackedVector2Array([
		Vector2(-42.0, 72.0), Vector2(-42.0, -72.0), Vector2(42.0, -72.0), Vector2(42.0, 72.0),
	])
	goal_visual.color = Color(0.25, 0.33, 0.38)
	goal_area.add_child(goal_visual)

	var inset := Polygon2D.new()
	inset.polygon = PackedVector2Array([
		Vector2(-24.0, 56.0), Vector2(-24.0, -56.0), Vector2(24.0, -56.0), Vector2(24.0, 56.0),
	])
	inset.color = Color(0.07, 0.10, 0.16)
	goal_area.add_child(inset)

	goal_area.body_entered.connect(_on_goal_body_entered)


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
	status_label.position = Vector2(20.0, 16.0)
	layer.add_child(status_label)


func _on_pickup_body_entered(body: Node, pickup: Area2D) -> void:
	if body != player or bool(pickup.get_meta("collected", false)):
		return
	pickup.set_meta("collected", true)
	collected_count += 1
	pickup.visible = false
	pickup.set_deferred("monitoring", false)
	_update_hud()


func _on_hazard_body_entered(body: Node) -> void:
	if body != player:
		return
	player.global_position = spawn_position
	player.velocity = Vector2.ZERO
	_update_hud("Hazard reset. Try the jump again.")


func _on_goal_body_entered(body: Node) -> void:
	if body != player or game_finished:
		return
	if collected_count < PICKUP_COUNT:
		_update_hud("The gate needs every spark.")
		return
	game_finished = true
	status_label.text = "Playable. You collected every spark and reached the gate."


func _update_hud(message := "") -> void:
	if status_label == null:
		return
	if collected_count == PICKUP_COUNT and goal_visual != null:
		goal_visual.color = Color(0.36, 0.88, 0.70)
	if message != "":
		status_label.text = "%s  Sparks %d/%d" % [message, collected_count, PICKUP_COUNT]
	else:
		status_label.text = "Sparks %d/%d — sprint with Shift, jump with W or Space" % [collected_count, PICKUP_COUNT]


func _circle_points(radius: float, count: int) -> PackedVector2Array:
	var points := PackedVector2Array()
	for index in range(count):
		var angle := TAU * float(index) / float(count)
		points.append(Vector2(cos(angle), sin(angle)) * radius)
	return points
