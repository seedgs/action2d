extends Camera2D

@export var player: Node2D
@export var screen_margin: float = 100
@export var follow_speed: float = 5.0

# 可选：摄像机默认位置（初始位置）
var default_position: Vector2

func _ready() -> void:
	default_position = position

func _process(delta: float) -> void:
	if not player:
		return

	var viewport_size = get_viewport().size
	var camera_rect = Rect2(position - viewport_size * 0.5, viewport_size).grow(-screen_margin)

	var target_pos = default_position  # 默认回到初始位置

	# 如果玩家超出边缘，则调整目标位置
	if player.global_position.x < camera_rect.position.x:
		target_pos.x = player.global_position.x + viewport_size.x * 0.5 - screen_margin
	elif player.global_position.x > camera_rect.position.x + camera_rect.size.x:
		target_pos.x = player.global_position.x - viewport_size.x * 0.5 + screen_margin

	if player.global_position.y < camera_rect.position.y:
		target_pos.y = player.global_position.y + viewport_size.y * 0.5 - screen_margin
	elif player.global_position.y > camera_rect.position.y + camera_rect.size.y:
		target_pos.y = player.global_position.y - viewport_size.y * 0.5 + screen_margin

	# 平滑插值
	position = position.lerp(target_pos, follow_speed * delta)
