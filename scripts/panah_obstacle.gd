extends AnimatableBody2D

@onready var player: AnimatedSprite2D = $AnimatedSprite2D

@export var kecepatan_tembak: float = 300.0
var aktif: bool = false

func _ready() -> void:
	hide()

func aktifkan() -> void:
	show()
	aktif = true

func _physics_process(delta: float) -> void:
	if aktif:
		move_and_collide(Vector2(-kecepatan_tembak * delta, 0))


func _on_hitbox_area_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		body.reloadLevel()
	pass # Replace with function body.
