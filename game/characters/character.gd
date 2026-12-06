class_name Character
extends Node2D

var data: CharacterData
var ground: Ground
var look: Look
var state: CharacterState


func _init(character_data: CharacterData, walk_ground: Ground) -> void:
  data = character_data
  ground = walk_ground
  name = data.id
  look = data.create_look()
  add_child(look)


func _ready() -> void:
  position = random_point(0.0, 1.0)
  state = IdleState.new(self)


func _process(delta: float) -> void:
  state = state.update(self, delta)


func random_point(from_ratio: float, to_ratio: float) -> Vector2:
  return ground.random_point(look.bounding_radius(), from_ratio, to_ratio)


func walk_toward(point: Vector2, delta: float) -> void:
  position = position.move_toward(point, data.speed * delta)
  look.face(point - position)
