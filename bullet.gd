extends Sprite2D

var direction = false

func init(d):
	direction = d
func _physics_process(_delta: float) -> void:
	if direction:
		position.x -= 8
	else:
		position.x += 8
func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()
