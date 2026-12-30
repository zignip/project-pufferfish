extends Button

var fishCount: int = 1
var fishPrice: float = 10



func _ready() -> void:
	CoinControl.coinsChanged.connect(_update_button)
	_update_button(CoinControl.coins)

func _update_button(coins: int) -> void:
	var cost := ceili(fishPrice)
	text = "Buy Fish (%d)" % cost
	if coins >= cost:
		Color.WHITE
	else: 
		Color.RED

func _on_pressed() -> void:
	var cost := ceili(fishPrice)
	fishPrice *= 1.1
	
	if CoinControl.spend(fishPrice):
		fishCount += 1
		#spawn in a fish
	else:
		fishPrice /= 1.1
		
#SPAWN FISH FUNCTION LATER
		
