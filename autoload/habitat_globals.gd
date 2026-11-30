extends Node

var animals_found: int = 0

signal animal_found()

func add_animal_found() -> void:
	animals_found += 1
	animal_found.emit()
