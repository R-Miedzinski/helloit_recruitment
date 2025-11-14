extends Polygon2D

var wedge_angle: float = 45.0
var radius: float = 100.0
var assigned_color: Color = Color(1, 0, 0)

var effect = WedgeResource.EffectType.NONE
var payload = ""

func redraw() -> void:
  var points = []
  points.append(Vector2.ZERO)

  var angle = deg_to_rad(self.wedge_angle / 2)
  var h = self.radius * cos(angle)
  var w = self.radius * sin(angle)

  points.append(Vector2(h, -w))
  points.append(Vector2(h, w))

  self.polygon = points
  self.get_node("Border").points = points
  self.color = self.assigned_color
