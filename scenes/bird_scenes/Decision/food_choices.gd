extends Node2D

@export_dir var image_folder: String = "res://assets/food_decision_images/"  # contains the good/bad subfolders
@export var margin: Vector2 = Vector2(60, 60)

const EXTENSIONS := ["png", "jpg", "jpeg", "webp", "svg"]

func _ready() -> void:
	populate()

func populate() -> void:
	for child in get_children():
		child.queue_free()

	var paths := _find_images(image_folder)
	if paths.is_empty():
		push_warning("No images found in %s" % image_folder)
		return

	var area := get_viewport_rect().size - margin * 2.0
	var cols := maxi(1, ceili(sqrt(paths.size() * area.x / area.y)))
	var rows := ceili(float(paths.size()) / cols)
	var cell := area / Vector2(cols, rows)

	for i in paths.size():
		var area_2d := Area2D.new()
		var sprite := Sprite2D.new()
		var collision := CollisionShape2D.new()
		var shape := RectangleShape2D.new()
		
		sprite.texture = load(paths[i])
		sprite.position = Vector2.ZERO
		shape.size = cell
		collision.shape = shape
		
		area_2d.position = margin + (Vector2(i % cols, i / cols) + Vector2(0.5, 0.5)) * cell
		area_2d.add_child(sprite)
		area_2d.add_child(collision)
		add_child(area_2d)
		area_2d.mouse_entered.connect(_on_location_hover.bind(area_2d))
		area_2d.mouse_exited.connect(_on_location_exit.bind(area_2d))
		area_2d.input_event.connect(_on_image_clicked.bind(i))
		

# Returns image paths from this folder and all subfolders, in sorted order.
func _find_images(folder: String) -> Array[String]:
	var paths: Array[String] = []
	var files := Array(DirAccess.get_files_at(folder))
	files.sort()
	for file in files:
		# Exported builds list files as "name.png.import" or "name.png.remap".
		var path := folder.path_join(file.trim_suffix(".import").trim_suffix(".remap"))
		if path.get_extension().to_lower() in EXTENSIONS and path not in paths:
			paths.append(path)
	var subs := Array(DirAccess.get_directories_at(folder))
	subs.sort()
	for sub in subs:
		paths.append_array(_find_images(folder.path_join(sub)))
	return paths
	
func _on_image_clicked(viewport, event, shape_idx, index):
	if event is InputEventMouseButton:
		if event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
				SceneManager.result_con = get_parent().consequences[index]
				SceneManager.change_scene("res://scenes/bird_scenes/Consequence/consequence.tscn")
				
func _on_location_hover(area: Area2D) -> void:
	area.get_child(0).modulate = Color(1.3, 1.3, 1.3)

func _on_location_exit(area: Area2D) -> void:
	area.get_child(0).modulate = Color.WHITE
