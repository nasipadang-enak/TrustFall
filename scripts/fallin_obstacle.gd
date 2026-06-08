extends AnimatableBody2D

var aktif = false
var kecepatan_jatuh = 400.0

func _physics_process(delta):
	if aktif:
		move_and_collide(Vector2(0, kecepatan_jatuh * delta))

func _on_player_detect_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		aktif = true
		print("Karakter Mati")

func _on_player_detect_body_exited(body: Node2D) -> void:
	pass  # tidak perlu reset, biar terus jatuh

func _on_hit_box_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		body.queue_free()
		print(body.name, " Terkena Hit")
