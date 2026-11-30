extends Node2D

# This function pulls all assets from the nest_location and adds them to the background in a split view
# The Oregon Coast Aquarium only has to alter the next_location file to change the images
# The nest location file displays the images in alphabetic order in the game. You can instead put numbers
# in front of the images to ensure a set order occurs when choosing a nest location.
# Column images use a 3:4 crop in order to fit, adjust this as needed since this number was used for 5 choices
func _ready() -> void:
	# Split view uses the column images; once a nest is chosen, use the full images instead
	var dir := "res://assets/nest_location_columns/"
	if GameState.nest_index >= 0:
		dir = "res://assets/nest_location_full/"
	var n := -1 # position of the current image in the folder (used for selecting future background)
	for f in DirAccess.get_files_at(dir):
		if f.ends_with(".import"):
			n += 1
			# Once a nest is chosen, only load that image so it fills the whole background
			if GameState.nest_index >= 0 and n != GameState.nest_index:
				continue
			var area := Area2D.new()
			area.name = f.trim_suffix(".import").get_basename()
			var s := Sprite2D.new() # Creates a sprite for each image in the file
			#s.name = f.trim_suffix(".import").get_basename()
			s.texture = load(dir + f.trim_suffix(".import"))
			area.add_child(s)
			var collision := CollisionShape2D.new()
			var shape := RectangleShape2D.new()
			collision.shape = shape
			area.add_child(collision)
			if GameState.nest_index < 0:
				area.input_event.connect(_on_location_clicked.bind(n))
				area.mouse_entered.connect(_on_location_hover.bind(area))
				area.mouse_exited.connect(_on_location_exit.bind(area))
			add_child(area)
	get_viewport().size_changed.connect(_layout)
	_layout()

# This function divides the background layout between all the images loaded from the previous function
# Because this works off of the children created for the background
func _layout() -> void:
	var rect: Rect2 = get_viewport().get_visible_rect()
	var slot: float = rect.size.x / float(get_child_count())
	var i := 0
	for child in get_children():
		if child is Area2D:
			var sprite := child.get_child(0) as Sprite2D
			var collision := child.get_child(1) as CollisionShape2D
			var tex: Vector2 = sprite.texture.get_size() # divides the view by the number of children pulled from the previous function
			sprite.centered = false
			sprite.offset = Vector2.ZERO
			# Image is stretched to fit the vertical and column width. Image cropping might be needed in order to create a more polished design.
			sprite.scale = Vector2(slot / tex.x, rect.size.y / tex.y)
			child.position = rect.position + Vector2(slot * i, 0)
			
			var shape := collision.shape as RectangleShape2D
			shape.size = Vector2(slot, rect.size.y)
			collision.position = Vector2(slot / 2.0, rect.size.y / 2.0)
			
			i += 1
			
func _on_location_clicked(viewport, event, shape_idx, index: int) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		GameState.nest_index = index
		SceneManager.result_con = get_parent().consequences[index]
		SceneManager.change_scene("res://scenes/bird_scenes/Consequence/consequence.tscn")
		print("Nest location", index)
		GameState.nest_index = index
		print(GameState.nest_index)
		
func _on_location_hover(area: Area2D) -> void:
	area.get_child(0).modulate = Color(1.3, 1.3, 1.3)

func _on_location_exit(area: Area2D) -> void:
	area.get_child(0).modulate = Color.WHITE
