extends Camera3D

@export var focused_target: Node3D
@export var focused_fov: float
@export var unfocused_target: Node3D
@export var unfocused_fov: float
@export var ease_time: float = 0.15

var focused: bool

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("unlock_cursor"):
		var tween := get_tree().create_tween()
		tween.set_parallel(true)
		tween.set_ease(Tween.EASE_OUT)
		tween.set_trans(Tween.TRANS_LINEAR)
		tween.tween_property(self, "position", focused_target.position, ease_time)
		tween.tween_property(self, "rotation",          focused_target.rotation, ease_time)
		tween.tween_property(self, "fov", focused_fov, ease_time)
		tween.play()
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		focused = true
		
	
	elif event.is_action_released("unlock_cursor"):
		var tween := get_tree().create_tween()
		tween.set_parallel(true)
		tween.set_ease(Tween.EASE_OUT)
		tween.set_trans(Tween.TRANS_LINEAR)
		tween.tween_property(self, "position", unfocused_target.position, ease_time)
		tween.tween_property(self, "rotation", unfocused_target.rotation, ease_time)
		tween.tween_property(self, "fov", unfocused_fov, ease_time)
		tween.play()
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		focused = false
	
	if event is InputEventMouseMotion and focused:
		rotation.x -= event.relative.y / 1000
		rotation.y -= event.relative.x / 1000
