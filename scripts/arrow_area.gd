extends Area2D

@onready var panah = get_node("../../ArrowObstacle/PanahObstacle")

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		panah.aktifkan()
