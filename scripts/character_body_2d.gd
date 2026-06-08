extends CharacterBody2D

@export var kecepatan_jalan : float = 200.0
@export var velocity_loncat : float = 300.0
@onready var player: AnimatedSprite2D = $AnimatedSprite2D

var hadap_kanan : bool = true
var gravity_flipped : bool = false

func _process(delta: float) -> void:
	var arah_jalan = Input.get_axis("jalan_kiri", "jalan_kanan")
	velocity.x = arah_jalan * kecepatan_jalan
	
	if gravity_flipped and not is_on_floor():
		velocity += -get_gravity() * delta 
	else:
		velocity += get_gravity() * delta 
	
	if Input.is_action_just_pressed("flip_gravity") and is_on_floor():
		gravity_flipped = ! gravity_flipped
		scale.y *= -1
		velocity.y *= -1
		
	elif Input.is_action_just_pressed("flip_gravity") and is_on_ceiling():
		gravity_flipped = !gravity_flipped
		scale.y *= -1
		velocity.y *= -1
	
	if Input.is_action_just_pressed("loncat"):
		if is_on_floor() and not gravity_flipped:
			velocity.y -= velocity_loncat
		elif is_on_ceiling() and gravity_flipped:
			velocity.y += velocity_loncat
	
	if velocity.x > 0 and !hadap_kanan:
		flip()
	if velocity.x <0 and hadap_kanan:
		flip()
	if position.y > 470:
		queue_free()
		print("Karakter mati")
	if  position.y < 150:
		queue_free()
		print("Karakter melewati batas")
		
	update_animation()
	move_and_slide()
	
func is_grounded() -> bool:
	return (is_on_floor() and not gravity_flipped) or (is_on_ceiling() and gravity_flipped)

	
func update_animation():
	if velocity.x != 0 and is_grounded():
		player.play("run")
	elif velocity.x == 0 and is_grounded():
		player.play("idle")
	elif velocity.y != 0:
		player.play("jump")
	pass

func flip():
	scale.x *= -1
	hadap_kanan = !hadap_kanan
