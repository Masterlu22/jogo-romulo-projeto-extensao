extends CharacterBody2D

const SPEED = 350.0

@onready var anim = $AnimatedSprite2D
@onready var hitbox = $hitbox_espada
@onready var barra_vida = get_tree().root.get_node("Cenario/CanvasLayer/life_bar")

var atacando = false
var vida := 100.0
var invencivel := false;
var mortes_no_ataque := 0
var imune := false
const TEMPO_INVENCIVEL := 1.0
const VOL_NADAR := -12.0
const VOL_MUDO := -60.0
const INICIO_NADAR := 0.10


func _ready():
	$SomNadar.volume_db = VOL_MUDO
	$SomNadar.play(INICIO_NADAR)
	
func _physics_process(delta: float) -> void:
	if not $SomNadar.playing:
		$SomNadar.play(INICIO_NADAR)
	
	if GameManager.atordoado:
		$SomNadar.volume_db = move_toward($SomNadar.volume_db, VOL_MUDO, 120.0 * delta)
		velocity = Vector2.ZERO
		move_and_slide()
		anim.play("romulo_atordoado")
		return
	
	if not invencivel:
		var directionx := Input.get_axis("move_left", "move_right")
		var directiony := Input.get_axis("move_up", "move_down")
	
		if directionx:
			velocity.x = directionx * SPEED
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)
		
		if directiony:
			velocity.y = directiony * SPEED
		else:
			velocity.y = move_toward(velocity.y, 0, SPEED)
		
		if directionx > 0:
			anim.flip_h = false
			hitbox.scale.x = 1.0
		elif directionx < 0:
			anim.flip_h = true
			hitbox.scale.x = -1.0
			
	move_and_slide()
	
	var nadando = velocity.length() > 10.0 and not invencivel
	var alvo_vol = VOL_NADAR if nadando else VOL_MUDO
	$SomNadar.volume_db = move_toward($SomNadar.volume_db, alvo_vol, 120.0 * delta)
	
	
	if Input.is_action_just_pressed("attack"):
		atacando = true
		anim.sprite_frames.set_animation_loop("attack", false)
		anim.play("attack")
		hitbox.monitoring = true

	if not atacando:
		if not invencivel:
			if velocity.length() > 0:
				anim.play("walk")
			else:
				anim.play("idle")
				
	if Input.is_action_just_pressed("especial"):
		GameManager.ativar_especial()

func _on_animated_sprite_2d_animation_finished() -> void:
	atacando = false
	hitbox.monitoring = false
	mortes_no_ataque = 0

func _on_hitbox_espada_body_entered(body):
	if body.is_in_group("inimigos"):
		GameManager.adicionar_pontos(15)
		var dano = 25.0
		
		if body.is_in_group("garrafa"):
			dano = 10.0
		elif body.is_in_group("canudo"):
			dano = 50.0
			
		var vida_antes = body.vida	
		body.tomar_dano(dano)
		
		if vida_antes <= dano:
			mortes_no_ataque += 1
			if mortes_no_ataque >= 2:
				GameManager.adicionar_pontos(100)
			else:
				GameManager.adicionar_pontos(60)	

func tomar_dano(origem: Vector2):
	if invencivel or imune or GameManager.atordoado:
		return
		
	vida -= 7.0
	barra_vida.value = vida
	invencivel = true
	modulate = Color.RED
	
	var direcao = (global_position - origem).normalized()
	velocity = direcao * 150.0
	
	if vida <= 0:
		vida = 100.0
		barra_vida.value = vida
		GameManager.perder_vida()
	
	if not is_inside_tree():
		return
	await get_tree().create_timer(0.5).timeout
	
	if not is_inside_tree():
		return
	modulate = Color.WHITE
	await get_tree().create_timer(0.5).timeout
	
	if not is_inside_tree():
		return
	invencivel = false
