extends Label

@onready var barra = $"../Especial_bar"

func _ready() -> void:
	var pulso := create_tween().set_loops()
	pulso.tween_property(self, "modulate:a", 0.3, 0.5)
	pulso.tween_property(self, "modulate:a", 1.0, 0.5)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	visible = barra.value >= barra.max_value
