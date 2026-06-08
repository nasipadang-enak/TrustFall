extends RigidBody2D

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		body.queue_free()

func _on_deteksi_pemain_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		apply_impulse(Vector2(-100, 0))
		await get_tree().create_timer(2.0).timeout  # tunggu 2 detik
		freeze = true  #bekukan setelah tumbang
		print("Pemain Masuk Jebakan Pohon")
		

func _on_deteksi_pemain_body_exited(body: Node2D) -> void:
	if body is CharacterBody2D:
		print("Pemain Keluar")
