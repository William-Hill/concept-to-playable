extends RefCounted

## Character visual factory. The recipe controls the placeholder character.
## Replace this module output with a sprite or model when the art lane starts.

const RECIPE_PATH := "res://character_recipe.json"
const HEX_DIGITS := "0123456789abcdefABCDEF"
const DEFAULT_RECIPE := {
	"character_name": "Workshop Hero",
	"body_color": "#f2488d",
	"accent_color": "#ffb847",
	"eye_color": "#101820",
	"body_width": 48.0,
	"body_height": 126.0,
}


static func load_recipe(path := RECIPE_PATH) -> Dictionary:
	## Return the character recipe, with defaults for missing or invalid values.
	var recipe := DEFAULT_RECIPE.duplicate()
	if not FileAccess.file_exists(path):
		return recipe
	var text := FileAccess.get_file_as_string(path)
	var parsed = JSON.parse_string(text)
	if typeof(parsed) != TYPE_DICTIONARY:
		return recipe
	for key in DEFAULT_RECIPE:
		if parsed.has(key):
			recipe[key] = parsed[key]
	return recipe


static func apply_visual(root: Node2D, marker: Node2D, recipe: Dictionary) -> void:
	## Build the placeholder character visual from one recipe.
	_clear_children(root)
	_clear_children(marker)

	var width := _number(recipe, "body_width", 48.0, 32.0, 72.0)
	var height := _number(recipe, "body_height", 126.0, 96.0, 150.0)
	var body_color := _color(recipe.get("body_color"), DEFAULT_RECIPE["body_color"])
	var accent_color := _color(recipe.get("accent_color"), DEFAULT_RECIPE["accent_color"])
	var eye_color := _color(recipe.get("eye_color"), DEFAULT_RECIPE["eye_color"])
	var half := width * 0.5

	var body := _polygon([
		Vector2(-half, 0.0),
		Vector2(-half * 0.75, -height * 0.73),
		Vector2(0.0, -height),
		Vector2(half * 0.75, -height * 0.73),
		Vector2(half, 0.0),
	], body_color)
	root.add_child(body)

	var chest := _polygon([
		Vector2(-half * 0.44, -height * 0.50),
		Vector2(0.0, -height * 0.70),
		Vector2(half * 0.44, -height * 0.50),
		Vector2(0.0, -height * 0.34),
	], accent_color)
	root.add_child(chest)

	var eye := _circle(5.0, eye_color)
	eye.position = Vector2(half * 0.22, -height * 0.78)
	root.add_child(eye)

	var foot_left := _polygon([
		Vector2(-half, 0.0),
		Vector2(-half * 0.18, 0.0),
		Vector2(-half * 0.18, 8.0),
		Vector2(-half, 8.0),
	], accent_color)
	root.add_child(foot_left)

	var foot_right := _polygon([
		Vector2(half * 0.18, 0.0),
		Vector2(half, 0.0),
		Vector2(half, 8.0),
		Vector2(half * 0.18, 8.0),
	], accent_color)
	root.add_child(foot_right)

	var crest := _polygon([
		Vector2(4.0, -height * 0.88),
		Vector2(30.0, -height * 0.80),
		Vector2(4.0, -height * 0.72),
	], accent_color)
	marker.add_child(crest)


static func _clear_children(root: Node) -> void:
	for child in root.get_children():
		child.queue_free()


static func _polygon(points: Array, color: Color) -> Polygon2D:
	var polygon := Polygon2D.new()
	polygon.polygon = PackedVector2Array(points)
	polygon.color = color
	return polygon


static func _circle(radius: float, color: Color) -> Polygon2D:
	var points := []
	for index in range(20):
		var angle := TAU * float(index) / 20.0
		points.append(Vector2(cos(angle), sin(angle)) * radius)
	return _polygon(points, color)


static func _number(recipe: Dictionary, key: String, fallback: float, minimum: float, maximum: float) -> float:
	var value = recipe.get(key, fallback)
	if typeof(value) != TYPE_INT and typeof(value) != TYPE_FLOAT:
		value = fallback
	return clampf(float(value), minimum, maximum)


static func _color(value, fallback: String) -> Color:
	var text := str(value).strip_edges()
	if not _valid_hex_color(text):
		text = fallback
	return Color.html(text)


static func _valid_hex_color(text: String) -> bool:
	if not text.begins_with("#"):
		return false
	if text.length() != 7 and text.length() != 9:
		return false
	for index in range(1, text.length()):
		if not HEX_DIGITS.contains(text[index]):
			return false
	return true
