class_name HealthComponent
extends Component

signal health_changed

@export var base_max_health: float

var max_health
var current_health

func _ready() -> void:
	super._ready()
	max_health = base_max_health
	current_health = max_health
	
func take_damage(amount: int):
	if amount <= 0:
		return
		
	current_health -= amount
	health_changed.emit()
	print(current_health)
