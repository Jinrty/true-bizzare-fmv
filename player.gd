extends Control

var max_hp: int = 25
var curr_hp: int = 25:
	set(value):
		curr_hp = clamp(value, 0, max_hp)
var energy:int = 3
var shield: int = 1

var deck: Array = []
var in_hand: Array = []
var not_drawn: Array = []
var discarded: Array = []

func take_demage(amount: int):
	if (shield > amount):
		shield - amount
	else:
		amount -= shield
		shield = 0
		curr_hp -= amount
		
	if (curr_hp == 0):
		die()

func die():
	print("Well yea, you died")
	

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	curr_hp += 30
	take_demage(25)
	print(curr_hp)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
