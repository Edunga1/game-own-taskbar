class_name ActiveState
extends CharacterState

var target := Vector2.ZERO


func _init(character: Character) -> void:
  target = character.random_point(IDLE_AREA_RATIO, 1.0)


func update(character: Character, delta: float) -> CharacterState:
  character.walk_toward(target, delta)
  if character.position == target:
    if randf() < SWITCH_CHANCE:
      return IdleState.new(character)
    target = character.random_point(IDLE_AREA_RATIO, 1.0)
  return self
