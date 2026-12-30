extends Button

var fishCount: int = 1
@export var fishPrice: float = 10
@export var fishIncome: float = 1
@export var fishPriceMult: float = 1.1
@export var fish: PackedScene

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
	if fish == null:
		push_warning("no fish selected" + name)
		return
	if !(CoinControl.spend(fishPrice)):
		return
	get_tree().current_scene.add_child(fish.instantiate())

	
	
	var cost := ceili(fishPrice)
	fishPrice *= fishPriceMult
	
	if CoinControl.spend(fishPrice):
		fishCount += 1
		#spawn in a fish
		
	else:
		fishPrice /= 1.1
