@tool
extends Component
class_name HitBoxComponent

@export var unit_type: UnitTypes = UnitTypes.MONKEY:
	set(value):
		unit_type = value
		if area_component:
			_update_collision()

@export var right_range: float:
	set(value):
		right_range = value
		if area_component:
			area_component.right_range = value
		
@export var left_range: float:
	set(value):
		left_range = value
		if area_component:
			area_component.left_range = value

@onready var area_component: AreaComponent = $AreaComponent

func _ready() -> void:
	super._ready()
	
	area_component.right_range = right_range
	area_component.left_range = left_range
	_update_collision()

func _update_collision():
	
	match unit_type:
		
		UnitTypes.MONKEY:
			area_component.area.collision_layer = 1
			
		UnitTypes.ENEMY:
			area_component.area.collision_layer = 2
			
	print(area_component.area.collision_layer)
