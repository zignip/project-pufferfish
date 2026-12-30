extends Node2D

@export var sprites: Array[Texture2D]
@export var values: Array[int] = [1,10,100,10000,100000]

@export var speed: float = 40

@onready var sprite: Sprite2D = $Sprite2D

var value: int = 1
var tier: int = 0
var popped: bool = false

func _ready() -> void:
	for i in values.size():
		if value >= values[i]:
			tier = i
	sprite.texture = sprites[tier]
	sprite.hframes = 2
	sprite.frame = 0

func _process(delta: float) -> void:
	if position.y <= 50:
		position.y = 50
		pop()
	position.y -= speed * delta

func pop() -> void:
	if popped:
		return
	CoinControl.addCoins(value)
	popped = true
	sprite.frame = 1
	
	var tween := create_tween()
	tween.tween_interval(0.2)	#popped frame duration
	tween.tween_callback(queue_free)	#delete bubble
