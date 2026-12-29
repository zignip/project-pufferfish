extends Button

@onready var chestAnimation: AnimatedSprite2D = $ChestAnimation

var  clickGain: int = 1

func _on_pressed() -> void:
	chestAnimation.frame = 0
	chestAnimation.play("Bounce")
	
	#coin logic
	CoinControl.addCoins(clickGain)
