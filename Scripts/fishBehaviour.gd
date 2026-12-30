extends Node2D

@export var speed: float = 60.0
@export var fishIncome: float = 1
@export var swimArea: Rect2 = Rect2(50,50,900,200)
@export var bubbleScene: PackedScene
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var timer: Timer = $Timer

var target: Vector2

func _ready() -> void:
	position = _randomPoint()
	target.x = swimArea.end.x
	target.y = _randomPoint().y
	timer.start()
	#target = _randomPoint()
	
	
func _randomPoint() -> Vector2:
	
	return Vector2(
		randf_range(swimArea.position.x,swimArea.end.x),
		randf_range(swimArea.position.y,swimArea.end.y)
		)
	
func _on_timer_timeout() -> void:
	#GAIN INCOME FUNCTION, ALSO SPAWN A BUBBLE
	var bubble = bubbleScene.instantiate()
	bubble.value = fishIncome
	bubble.position = global_position
	
	get_tree().current_scene.add_child(bubble)
	timer.start()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	
	#true/false
	sprite.flip_h = target.x < position.x
	position = position.move_toward(target, speed * delta)
	
	if position == target:
		if position.x == swimArea.end.x:
			target.x = swimArea.end.x - swimArea.size.x
		else: target.x = swimArea.end.x
		target.y = _randomPoint().y
		
		
