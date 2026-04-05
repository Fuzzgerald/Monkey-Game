class_name Component
extends Node

enum Direction{
	RIGHT = 1,
	LEFT = -1,
}

enum UnitTypes{
	MONKEY,
	ENEMY,
}

var parent: Node2D

func _ready() -> void:
	
	parent = owner
