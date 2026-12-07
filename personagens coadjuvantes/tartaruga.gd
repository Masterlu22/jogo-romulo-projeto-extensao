extends CharacterBody2D

@onready var anim = $AnimatedSprite2D

func ser_eliminada():
	queue_free()
	
func _physics_process(delta: float) -> void:
	anim.play("idle")	
