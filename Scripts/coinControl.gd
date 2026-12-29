extends Node

signal coinsChanged(amount: int)
var coins: int = 0

func addCoins(amount: int) -> void:
	coins += amount
	coinsChanged.emit(coins)
	
func spend(amount: int) -> bool:
	if coins < amount:
		return false
	coins -= amount
	coinsChanged.emit(coins)
	return true
	
