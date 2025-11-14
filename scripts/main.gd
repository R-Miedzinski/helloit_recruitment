extends Node2D

@onready var roulette = $Roulette
@onready var pointer = $Pointer

@onready var spin_button = $SpinButton
@onready var effect_feedback = $EffectFeedback

@onready var roulette_controller = $RouletteSelector

var roulettes: Array[RouletteResource] = [
  load("res://resources/roulettes/roulette_1.tres"),
  load("res://resources/roulettes/roulette_2.tres"),
  load("res://resources/roulettes/roulette_3.tres"),
]
var selected_roulette: int = -1

func update_pointer_position() -> void:
    var buffer = max(30, self.roulette.radius * 0.02)

    self.pointer.position.y = - (self.roulette.radius + buffer)
    self.pointer.get_node("Line2D").points = self.pointer.polygon

func update_roulette_label() -> void:
  self.roulette_controller.get_node("Label").text = "%d / %d" % [self.selected_roulette + 1, self.roulettes.size()]

func redraw() -> void:
    self.roulette.redraw()
    self.update_pointer_position()
    self.update_roulette_label()
    self.effect_feedback.text = ""

func _ready() -> void:
  self.spin_button.connect("pressed", self._on_spin_button_pressed)

  self.roulette_controller.get_node("NextRoulette").connect("pressed", func() -> void:
    self._select_roulette(1)
  )
  self.roulette_controller.get_node("PrevRoulette").connect("pressed", func() -> void:
    self._select_roulette(-1)
  )

  self.roulette.connect("spin_finished", self._on_spin_finished)

  self.selected_roulette = 0
  self.roulette.init(self.roulettes[self.selected_roulette])
  self.redraw()

func _on_spin_button_pressed() -> void:
  if !self.roulette.is_spining:
      var angle_to_rotate = randf() * self.roulette.FULL_ROTATION + self.roulette.min_spins * self.roulette.FULL_ROTATION
      self.roulette.spin(angle_to_rotate)

func _select_roulette(step: int) -> void:
  if self.roulette.is_spining:
    return

  if self.roulettes.size() == 0:
    self.selected_roulette = -1
    push_error("No roulettes available to select.")
    return

  self.selected_roulette = (self.selected_roulette + step) % self.roulettes.size()
  if self.selected_roulette < 0:
    self.selected_roulette += self.roulettes.size()
  var roulette_resource = self.roulettes[self.selected_roulette]

  self.roulette.init(roulette_resource)
  self.redraw()

func _on_spin_finished(wedge: Node) -> void:
  print("Spin finished, landed on wedge with effect id: %d and payload: %s" % [wedge.effect, wedge.payload])

  match wedge.effect:
      WedgeResource.EffectType.NONE:
        self.effect_feedback.text = "No Effect"
      WedgeResource.EffectType.DAMAGE:
        if int(wedge.payload) > 1:
          self.effect_feedback.text = "Deal %s points of damage" % wedge.payload
        else:
          self.effect_feedback.text = "Deal 1 point of damage"
      WedgeResource.EffectType.MOVE:
        if int(wedge.payload) > 1:
          self.effect_feedback.text = "Move by %s spaces" % wedge.payload
        else:
          self.effect_feedback.text = "Move by 1 space"
      WedgeResource.EffectType.HEAL:
        if int(wedge.payload) > 1:
          self.effect_feedback.text = "Heal %s points" % wedge.payload
        else:
          self.effect_feedback.text = "Heal 1 point"
      WedgeResource.EffectType.BLOCK:
        self.effect_feedback.text = "Block"
      WedgeResource.EffectType.CAST_SPELL:
        self.effect_feedback.text = "Cast spell: %s" % wedge.payload
