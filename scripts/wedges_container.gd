extends Node2D

var wedges = []
var wedges_configuration: Array[WedgeResource] = []

var radius: float = 100.0
var number_of_wedges: int = 8

const wedge = preload("res://scenes/wedge.tscn")

func register_wedge_configuration(wedge_resources: Array[WedgeResource]) -> void:
  self.wedges_configuration.clear()

  for wedge_resource in wedge_resources:
    self.wedges_configuration.append(wedge_resource)

  self.check_for_valid_configuration()

func check_for_valid_configuration() -> bool:
  var total_segments = self.wedges_configuration.reduce(
    func(accum, _wedge):
      return accum + _wedge.segments,
    0)

  if total_segments != self.number_of_wedges:
    push_error("Wedges configuration invalid: total segments (%d) do not match number_of_wedges (%d)" % [total_segments, self.number_of_wedges])
    return false
  return true

func redraw() -> void:
  for existing_wedge in self.wedges:
    remove_child(existing_wedge)
  self.wedges.clear()

  var wedge_angle = 360.0 / float(self.number_of_wedges)

  if not self.check_for_valid_configuration():
    push_error("Cannot redraw wedges container: wedges configuration invalid.")
    return

  for wedge_resource in self.wedges_configuration:
    for i in wedge_resource.segments:
      var new_wedge = wedge.instantiate()
      new_wedge.wedge_angle = wedge_angle
      new_wedge.radius = self.radius
      new_wedge.assigned_color = wedge_resource.color
      new_wedge.effect = wedge_resource.effect
      new_wedge.payload = wedge_resource.payload

      if i == int(wedge_resource.segments / 2.):
        var new_wedge_label = new_wedge.get_node("Label")
        new_wedge_label.text = WedgeResource.effect_type_names.get(wedge_resource.effect, "None") + " " + wedge_resource.payload
        new_wedge_label.rotation_degrees = - new_wedge.rotation_degrees
        new_wedge_label.position = Vector2(self.radius * 0.3, 0)
      
      new_wedge.redraw()
      new_wedge.rotation_degrees = wedge_angle * (float(len(self.wedges)) + 0.5)

      add_child(new_wedge)
      self.wedges.append(new_wedge)

func get_wedge(index: int):
  if index >= 0 and index < len(self.wedges):
    return self.wedges[index]
  return null
