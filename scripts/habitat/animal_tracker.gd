extends Label

func _ready() -> void:
	HabitatGlobals.animal_found.connect(_on_animal_found)

func _on_animal_found() -> void:
	text = str(HabitatGlobals.animals_found) + "/10 Animals Found"
