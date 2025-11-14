class_name WedgeResource
extends Resource

enum EffectType {
    NONE,
    DAMAGE,
    MOVE,
    HEAL,
    BLOCK,
    CAST_SPELL
}

const effect_type_names = {
    EffectType.NONE: "None",
    EffectType.DAMAGE: "Damage",
    EffectType.MOVE: "Move",
    EffectType.HEAL: "Heal",
    EffectType.BLOCK: "Block",
    EffectType.CAST_SPELL: "Cast Spell"
}

@export var segments: int = 1
@export var color: Color = Color.YELLOW
@export var effect: EffectType = EffectType.NONE
@export var payload = ""

func _init(_segments: int = 1, _color: Color = Color.YELLOW, _effect: EffectType = EffectType.NONE, _payload: String = "") -> void:
  self.segments = _segments
  self.color = _color
  self.effect = _effect
  self.payload = _payload