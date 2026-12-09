class_name FootShadow
extends Node2D

const COLOR := Color(0.0, 0.0, 0.0, 0.3)
const FLATNESS := 0.5

var size: float


func _init(shadow: Dictionary, body_radius: float) -> void:
  size = shadow.get("size", body_radius)
  position.y = shadow.get("offset_y", body_radius)
  scale.y = FLATNESS


func _draw() -> void:
  draw_circle(Vector2.ZERO, size / 2.0, COLOR)
