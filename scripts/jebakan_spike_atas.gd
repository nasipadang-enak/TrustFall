extends StaticBody2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
	visible = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_player_detect_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		visible = true
	pass # Replace with function body.


func _on_hitbox_body_entered(body: Node2D) -> void:
	pass # Replace with function body.
	if body is CharacterBody2D:
		body.reloadLevel()
