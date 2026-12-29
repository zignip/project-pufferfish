extends Label

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	CoinControl.coinsChanged.connect(_onCoinChange)
	_onCoinChange(CoinControl.coins)
	
func _onCoinChange(amount: int) -> void:
	text = "Coins: %d" % amount
