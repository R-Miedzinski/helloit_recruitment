extends AnimatableBody2D

const FULL_ROTATION = 360.0
const MIN_STEP_ANGLE = 1.0

var is_spining: bool = false
var to_spin: float = 0.0
var total_to_spin: float = 0.0
var direction: float = 1.0

var spin_speed: float = 0.0

@export var min_spins: int = 2
@export var max_spin_speed: float = 2 * FULL_ROTATION # degrees per second
@export var acceleration: float = 500.0
@export var dumpening_percent: float = 0.3

@export var radius: float = 30.0
@export var number_of_wedges: int = 8

@export var selection_offset: float = 90.0

@onready var background = $Background
@onready var wedges_container = $WedgesContainer

@export var wedges_configuration: Array[WedgeResource] = []

signal spin_finished()

func init(res: RouletteResource) -> void:
  self.min_spins = res.min_spins
  self.max_spin_speed = res.max_spin_speed
  self.acceleration = res.acceleration
  self.dumpening_percent = res.dumpening_percent

  self.radius = res.radius
  self.selection_offset = res.selection_offset
  self.number_of_wedges = 0
  for wedge_res in res.wedges_configuration:
    self.number_of_wedges += wedge_res.segments

  self.wedges_configuration = res.wedges_configuration.duplicate()
  self.rotation_degrees = 0.0

func spin(angle: float) -> void:
  self.is_spining = true

  self.to_spin = abs(angle)
  self.total_to_spin = abs(angle)
  self.direction = 1.0 if angle >= 0.0 else -1.0

func redraw() -> void:
  background.texture.width = self.radius * 2
  background.texture.height = self.radius * 2

  wedges_container.radius = self.radius
  wedges_container.number_of_wedges = self.number_of_wedges
  wedges_container.register_wedge_configuration(self.wedges_configuration)
  wedges_container.redraw()

func get_current_wedge():
  var wedge_angle = FULL_ROTATION / float(self.number_of_wedges)
  
  var current_rotation = self.rotation_degrees + 180.0 # normalize to [0.0, 360.0] range
  current_rotation -= selection_offset
  if current_rotation < 0.0:
    current_rotation += FULL_ROTATION

  var index = floor((FULL_ROTATION - current_rotation) / wedge_angle)
  index = int(fposmod(index, self.number_of_wedges))

  return wedges_container.get_wedge(index)

func _physics_process(delta: float) -> void:
  if self.is_spining:
    if self.spin_speed < self.max_spin_speed:
      self.spin_speed += self.acceleration * delta
      if self.spin_speed > self.max_spin_speed:
        self.spin_speed = self.max_spin_speed

    var step: float = self.spin_speed * delta

    if to_spin / total_to_spin < self.dumpening_percent:
      step *= to_spin / (total_to_spin * self.dumpening_percent)

    if step < MIN_STEP_ANGLE:
      step = MIN_STEP_ANGLE

    self.to_spin -= step
    self.rotation_degrees += self.direction * step

    if self.to_spin <= 0.0:
      self.is_spining = false
      self.to_spin = 0.0
      self.spin_speed = 0.0

      emit_signal("spin_finished", self.get_current_wedge())
