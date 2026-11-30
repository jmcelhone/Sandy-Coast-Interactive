extends Node2D

@export var dig_threshold: float = 5000.0
@export var animal_texture: Texture2D

@onready var animal_sprite: Sprite2D = $AnimalSprite
@onready var bubble_spot: AnimatedSprite2D = $SandFade/BubbleSpot
@onready var sand_particles: CPUParticles2D = $SandParticles
@onready var dirt1: AudioStreamPlayer = $Dirt1
@onready var dirt2: AudioStreamPlayer = $Dirt2
@onready var got_animal: AudioStreamPlayer = $GotAnimal

var dig_progress: float = 0.0
var is_dragging: bool = false
var last_pos: Vector2
var revealed: bool = false

func _ready():
	animal_sprite.modulate.a = 0.0
	animal_sprite.texture = animal_texture
	bubble_spot.play("default")

func _input(event):
	if revealed:
		bubble_spot.modulate.a = .0
		animal_sprite.modulate.a = 1.0
		bubble_spot.stop()
		return
	if event is InputEventScreenTouch or event is InputEventMouseButton:
		is_dragging = event.pressed
		last_pos = event.position
		if randi() % 2 == 0:
			dirt1.play()
		else:
			dirt2.play()
		dirt1.play()
		
	elif (event is InputEventScreenDrag or event is InputEventMouseMotion) and is_dragging:
		dig_progress += event.position.distance_to(last_pos)
		last_pos = event.position
		var percent = clamp(dig_progress / dig_threshold, 0.0, 1.0)
		bubble_spot.modulate.a = 1.0 - percent
		animal_sprite.modulate.a = percent
		sand_particles.emitting = true
		if percent >= 0.85 and not revealed:
			got_animal.play()
			revealed = true
