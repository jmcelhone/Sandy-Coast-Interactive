extends Node

var idle_timer: Timer


var selected_decision: DecisionData

var result_con: ConsequenceData




#most likely needed for end scene
#var choices: Array[String] = []
var score: int = 0
var end_result: EndData

func _ready() -> void:
	idle_timer = Timer.new()
	idle_timer.wait_time = 120.0
	idle_timer.one_shot = true
	idle_timer.timeout.connect(_on_idle_timer_timeout)
	add_child(idle_timer)
	idle_timer.start()
	print("Idle timer started")

func chose_end() -> void:
	if score > 2:
		end_result = load("res://data/End/greatend.tres")
	elif score > 0:
			end_result = load("res://data/End/goodend.tres")
	else:
		end_result = load("res://data/End/badend.tres")


func change_scene(path: String) -> void:
	get_tree().change_scene_to_file(path)

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton or event is InputEventScreenTouch or event is InputEventKey:
		reset_idle_timer()


func _on_idle_timer_timeout() -> void:
	if get_tree().current_scene.scene_file_path == "res://scenes/main.tscn":
		return

	GameState.nest_index = -1
	score = 0
	change_scene("res://scenes/main.tscn")
	
func reset_idle_timer() -> void:
	idle_timer.start()
