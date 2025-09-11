extends CharacterBody2D

class_name player 

@export var gravity_force: float= 0.0 # 重力初始值
@export var speed_horizonal: float = 0.0 # 横向移动初始值
@export var first_jump_force: float = 0.0 # 一段跳初始值


var jump_count: int = 0 # 跳跃统计
var max_jump_count: int = 2 # 最大跳跃次数


func _process(delta: float)-> void:

	gravity(delta) # 启用重力的函数
	move_and_slide() # 检测 player 与 地面 的碰撞
	player_action() # 启用player动作的函数

	if is_on_floor():
		jump_count = 0 # 当player与地面接触时，跳跃统计归零

	
func gravity(delta: float)-> void:

	velocity.y += gravity_force * delta * 100



func player_action()-> void:

	# (get_axis)：通过指定两个动作（一个负动作和一个正动作）获取轴输入
	# 以player为中心，x轴正方向向右，负方向向左
	velocity.x = Input.get_axis("Left", "Right") * speed_horizonal * 100 # player横向移动

	if Input.is_action_just_pressed("Jump") and jump_count < max_jump_count: # 跳跃 

		velocity.y = -first_jump_force * 100

		jump_count += 1

		if jump_count > 1:
			velocity.y = -first_jump_force * 40 # 二段跳的力为一段跳的40%

		

			