extends Component
class_name MovementComponent

@export var direction: Direction = Direction.RIGHT
@export var base_speed: float
@export var base_speed_multiplier: float = 1.0

var current_speed: float
var speed_multiplier: float


func _ready() -> void:
	super._ready()
	speed_multiplier = base_speed_multiplier
	_set_speed(base_speed)

func _set_speed(amount: float):
	current_speed = amount * speed_multiplier

func _physics_process(delta: float) -> void:
	
	parent.global_position.x += current_speed * Constants.TILE_SIZE * direction * delta
