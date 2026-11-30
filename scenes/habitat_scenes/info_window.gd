extends Control

@onready var animal_image: TextureRect = $Panel/AnimalImage
@onready var animal_name: Label = $Panel/AnimalName
@onready var animal_blurb: RichTextLabel = $Panel/AnimalBlurb

func _ready() -> void:
	visible = false
	modulate.a = 0.0

func show_info(image: Texture2D, name_text: String, blurb_text: String) -> void:
	animal_image.texture = image
	animal_name.text = name_text
	animal_blurb.text = blurb_text
	
	visible = true
	var tween: Tween = create_tween()
	tween.tween_property(self, "modulate:a", 1.0, 0.3)
	
func _on_panel_gui_input(event: InputEvent) -> void:
	if event is InputEventScreenTouch and event.pressed:
		_hide_info()

func _hide_info() -> void:
	var tween: Tween = create_tween()
	tween.tween_property(self, "modulate:a", 0.0, 0.3)
	await tween.finished
	visible = false
