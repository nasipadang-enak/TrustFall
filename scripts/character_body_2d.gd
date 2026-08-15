extends CharacterBody2D

@export var kecepatan_jalan: float = 200.0
@export var velocity_loncat: float = 300.0
@export var batas_atas: float = 470
@export var batas_bawah: float = 150
@onready var player: AnimatedSprite2D = $AnimatedSprite2D

var hadap_kanan: bool = true
var gravity_flipped: bool = false

func _process(delta: float) -> void:
	var arah_jalan = Input.get_axis("jalan_kiri", "jalan_kanan")
	velocity.x = arah_jalan * kecepatan_jalan

func _physics_process(delta: float) -> void:
	if gravity_flipped and not is_on_floor():
		velocity += -get_gravity() * delta
	else:
		velocity += get_gravity() * delta

	if Input.is_action_just_pressed("flip_gravity"):
		if is_on_floor() or is_on_ceiling():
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
	if velocity.x < 0 and hadap_kanan:
		flip()

	if position.y > batas_atas or position.y < batas_bawah:
		reloadLevel()
		print("Karakter mati/melewati batas")

	# Cek collision spike
	for i in get_slide_collision_count():
		var colision = get_slide_collision(i)
		var colider = colision.get_collider()
		if colider is TileMapLayer and colider.name == "TileMapSpikes":
			reloadLevel()
			print("Player mati kena spike")

	update_animation()
	move_and_slide()

func is_grounded() -> bool:
	return (is_on_floor() and not gravity_flipped) or (is_on_ceiling() and gravity_flipped)

func update_animation() -> void:
	if velocity.x != 0 and is_grounded():
		player.play("run")
	elif velocity.x == 0 and is_grounded():
		player.play("idle")
	elif velocity.y != 0:
		player.play("jump")
		
		

func flip() -> void:
	scale.x *= -1
	hadap_kanan = !hadap_kanan
	
func reloadLevel() -> void:
	queue_free()
	get_tree().reload_current_scene()
