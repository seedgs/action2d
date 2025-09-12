extends Camera2D

@export var player: Node2D
@export var vertical_margin: float = 50.0  # 上方触发区
@export var follow_speed: float = 5.0      # 平滑速度

func _ready() -> void:
	make_current()

func _process(delta: float) -> void:
	if not player:
		return

	var viewport_size = get_viewport().size
	var target_position = Vector2()

	# --- 水平始终居中 ---
	target_position.x = player.global_position.x

	# --- 垂直逻辑 ---
	var screen_top = global_position.y - viewport_size.y / 2
	var trigger_top = screen_top + vertical_margin

	if player.global_position.y < trigger_top:
		# 人物接近顶部：相机跟随上移
		target_position.y = player.global_position.y
	else:
		# 默认始终把人物放在屏幕正中央
		target_position.y = player.global_position.y

	# --- 平滑插值 ---
	global_position = global_position.lerp(target_position, follow_speed * delta)
