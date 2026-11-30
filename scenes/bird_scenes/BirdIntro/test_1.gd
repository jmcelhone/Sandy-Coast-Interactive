extends Button

func _ready() -> void:
	pressed.connect(_on_pressed)

func _on_pressed() -> void:
	GameState.nest_index = -1
	SceneManager.score = 0
	SceneManager.selected_decision = get_parent().decision_1
	SceneManager.change_scene("res://scenes/bird_scenes/Decision/decision_scene.tscn")
