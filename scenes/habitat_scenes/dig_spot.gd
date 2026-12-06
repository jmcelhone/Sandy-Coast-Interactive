extends Node2D

@export var dig_threshold: float = 2000.0
@export var animal_texture: Texture2D
@export var animal_image: Texture2D
@export var animal_name: String
@export var animal_blurb: String
@export var animal_texture_scale: float

@onready var animal_sprite: Sprite2D = $AnimalSprite
@onready var bubble_spot: AnimatedSprite2D = $SandFade/BubbleSpot
@onready var sand_particles: CPUParticles2D = $SandParticles
@onready var dirt1: AudioStreamPlayer = $Dirt1
@onready var dirt2: AudioStreamPlayer = $Dirt2
@onready var got_animal: AudioStreamPlayer = $GotAnimal
@onready var info_window: Control = get_tree().get_first_node_in_group("info_window")

var dig_progress: float = 0.0
var is_dragging: bool = false
var last_pos: Vector2
var revealed: bool = false

func _ready() -> void:
	animal_sprite.modulate.a = 0.0
	animal_sprite.texture = animal_texture
	animal_sprite.scale = Vector2(animal_texture_scale, animal_texture_scale)
	bubble_spot.play("default")

func _is_within_bounds(pos: Vector2) -> bool:
	var tex_size: Vector2 = bubble_spot.sprite_frames.get_frame_texture(bubble_spot.animation, bubble_spot.frame).get_size()
	var half_size: Vector2 = (tex_size * bubble_spot.scale) / 2.0
	var center: Vector2 = bubble_spot.global_position
	return pos.x > center.x - half_size.x and pos.x < center.x + half_size.x \
		and pos.y > center.y - half_size.y and pos.y < center.y + half_size.y

func _input(event: InputEvent) -> void:
	if revealed:
		bubble_spot.modulate.a = .0
		animal_sprite.modulate.a = 1.0
		bubble_spot.stop()
		return

	if event is InputEventScreenTouch or event is InputEventMouseButton:
		if not _is_within_bounds(event.position):
			return
		is_dragging = event.pressed
		last_pos = event.position

	elif (event is InputEventScreenDrag or event is InputEventMouseMotion) and is_dragging:
		if not _is_within_bounds(event.position):
			return
		if not (dirt1.playing or dirt2.playing):
			if randi() % 2 == 0: dirt1.play()
			else: dirt2.play()
		dig_progress += event.position.distance_to(last_pos)
		last_pos = event.position
		var percent: float = clamp(dig_progress / dig_threshold, 0.0, 1.0)
		bubble_spot.modulate.a = 1.0 - percent
		animal_sprite.modulate.a = percent
		sand_particles.emitting = true
		if percent >= 0.85 and not revealed:
			got_animal.play()
			revealed = true
			info_window.show_info(animal_image, animal_name, animal_blurb)
			HabitatGlobals.add_animal_found()
