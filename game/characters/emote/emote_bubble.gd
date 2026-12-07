class_name EmoteBubble
extends Node2D

@onready var layout: VBoxContainer = $Layout
@onready var content: TextureRect = %Content


func _ready() -> void:
  hide()


func show_texture(texture: Texture2D) -> void:
  content.texture = texture
  layout.size = layout.get_combined_minimum_size()
  layout.position = Vector2(-layout.size.x / 2.0, -layout.size.y)
  show()
