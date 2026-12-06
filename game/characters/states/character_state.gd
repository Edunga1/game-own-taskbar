@abstract
class_name CharacterState
extends RefCounted

const IDLE_AREA_RATIO := 0.3
const SWITCH_CHANCE := 0.2


@abstract func update(character: Character, delta: float) -> CharacterState
