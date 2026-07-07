extends Node2D

#Создает в Инспекторе поле - куда можно положить нужную сцену
@export var enemy_scene: PackedScene

const ROWS = 4
const COLUMNS = 8

const START_X = 256
const START_Y = 100

const OFFSET_X = 80
const OFFSET_Y = 70

var current_row = 0
var current_column = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Timer.start()
	pass # Replace with function body.

func _on_timer_timeout():
	if current_row >= ROWS:
		$Timer.stop()
		return
	var enemy = enemy_scene.instantiate()
	enemy.position = Vector2(
		START_X + current_column * OFFSET_X,
		START_Y + current_row	* OFFSET_Y
	)
	add_child(enemy)
	
	current_column += 1
	if current_column >= COLUMNS:
		current_column = 0
		current_row += 1
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
