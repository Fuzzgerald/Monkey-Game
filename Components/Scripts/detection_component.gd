@tool
extends Component
class_name DetectionComponent

signal target_selected

enum SortTypes{
	HIGHEST_RIGHT,
	HIGHEST_LEFT,
}

@export var sort_type: SortTypes

@export var target_type: UnitTypes = UnitTypes.ENEMY:
	set(value):
		target_type = value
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

var target_unit: Node2D
var units_in_range: Array[Node2D] = []

@onready var area_component: AreaComponent = $AreaComponent

func _ready() -> void:
	super._ready()
	
	area_component.right_range = right_range
	area_component.left_range = left_range
	_update_collision()
	
	area_component.area.area_entered.connect(_get_unit)
	area_component.area.area_exited.connect(_remove_unit)
	

func _update_collision():
	
	match target_type:
		
		UnitTypes.MONKEY:
			area_component.area.collision_mask = 1
			
		UnitTypes.ENEMY:
			area_component.area.collision_mask = 2
			
	print(area_component.area.collision_mask)
	
func _get_unit(unit : Node2D):
	
	var new_unit = unit.owner
	
	if units_in_range.has(new_unit):
		return
		
	units_in_range.append(new_unit)
	_sort_units()
	
	
func _remove_unit(unit : Node2D):
	
	var new_unit = unit.owner
	
	if not units_in_range.has(new_unit):
		return
		
	units_in_range.erase(new_unit)
	_sort_units()
	
func _sort_units():
	
	if units_in_range.is_empty():
		return
		
	match sort_type:
		
		SortTypes.HIGHEST_RIGHT:
			units_in_range.sort_custom(_sort_highest_right)
			
		SortTypes.HIGHEST_LEFT:
			units_in_range.sort_custom(_sort_highest_left)
			
	target_unit = units_in_range.front()
	target_selected.emit()
	print(units_in_range)
		
func _sort_highest_right(a: Node2D, b: Node2D):
	
	if a.global_position.x > b.global_position.x:
		return a
	
	return b
	
func _sort_highest_left(a: Node2D, b: Node2D):
	
	if a.global_position.x < b.global_position.x:
		return a
		
	return b
