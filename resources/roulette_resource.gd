class_name RouletteResource
extends Resource

@export var min_spins: int = 2
@export var max_spin_speed: float = 720.0 # degrees per second
@export var acceleration: float = 500.0
@export var dumpening_percent: float = 0.3
@export var radius: float = 30.0
@export var selection_offset: float = 90.0

@export var wedges_configuration: Array[WedgeResource] = []
