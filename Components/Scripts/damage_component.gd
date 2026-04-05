#@tool
#extends DetectionComponent
#class_name DamageComponent
#
#var remaining_pierce
#
#var damaged_units : Array[Node2D]
#
#
#func _ready() -> void:
	#super._ready()
	#
	#remaining_pierce = stats.pierce
	#detection_component = false
	#
	#stats.detection_changed.disconnect(_set_variables)
	#stats.damage_size_changed.connect(_set_variables)
	#target_selected.connect(_deal_damage)
	#
#func _set_variables():
	#
	#forwards_size = stats.forwrds_size_damage
	#backwards_size = stats.backwards_size_damage
	#
	#_update_shape()
	#
#func _get_unit(unit : Node2D):
	#
	#var new_unit = unit.get_parent().get_parent()
	#
	#if damaged_units.has(new_unit):
		#return
		#
	#super._get_unit(unit)
	#
#func _deal_damage():
	#
	#if not target_unit:
		#return
		#
	#if remaining_pierce <= 0:
		#return
		#
	#if not target_unit.has_node("HealthComponent"):
		#return
		#
	#var health_component: HealthComponent = target_unit.get_node("HealthComponent")
	#health_component._take_damage(stats.damage)
	#remaining_pierce -= 1
	#
	#damaged_units.append(target_unit)
	#_remove_unit(target_unit)
