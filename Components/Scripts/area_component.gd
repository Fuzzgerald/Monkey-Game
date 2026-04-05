@tool
extends Component
class_name AreaComponent

@export var right_range: float: 
	set(value):
		right_range = value
		if area:
			_update_shape()
@export var left_range: float: 
	set(value):
		left_range = value
		if area:
			_update_shape()


@onready var area: Area2D = $Area2D
@onready var box: CollisionShape2D = $Area2D/CollisionShape2D

func _ready() -> void:
	super._ready()
	
	box.shape = box.shape.duplicate()
	_update_shape()

func _update_shape():
	
	if left_range > right_range:
		print("left_range cannot be bigger than right_range")
		box.shape.size.x = 0
		return
		
	if right_range < left_range:
		print("right_range cannot be bigger that right_range")
		box.shape.size.x = 0
		return
		
	var offset_direction: int
	
	if right_range < 0:
		offset_direction = -1
	else:
		offset_direction = 1
		
	var new_shape_size = (right_range - left_range) * Constants.TILE_SIZE
	var new_shape_position = (offset_direction * new_shape_size) / 2
	box.shape.size.x = new_shape_size
	
	if offset_direction > 0:
		box.position.x = (new_shape_position + (left_range * Constants.TILE_SIZE))
	else:
		box.position.x = (new_shape_position + (right_range * Constants.TILE_SIZE))
	 
	
