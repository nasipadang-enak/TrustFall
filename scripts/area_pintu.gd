extends Area2D

@onready var anim : AnimatedSprite2D = $AnimatedSprite2D
	
func _on_body_entered(body):
	if body is CharacterBody2D:
		anim.play("pintu")
		print("body masuk: ", body.name)

func _on_body_exited(body):
	if body is CharacterBody2D:
		anim.stop()
	
	pass # Replace with function body.
