class_name IdleState
extends CharacterState

const SWITCH_INTERVAL := 3.0
const HOME_EMOTE := preload("res://characters/emote/emoji_home.png")

var spot := Vector2.ZERO
var standing_time := 0.0


func _init(character: Character) -> void:
  spot = character.random_point(0.0, IDLE_AREA_RATIO)
  character.emote.show_texture(HOME_EMOTE)


func update(character: Character, delta: float) -> CharacterState:
  if character.position != spot:
    character.walk_toward(spot, delta)
    if character.position == spot:
      character.emote.hide()
    return self
  standing_time += delta
  if standing_time >= SWITCH_INTERVAL:
    standing_time = 0.0
    if randf() < SWITCH_CHANCE:
      return ActiveState.new(character)
  return self
