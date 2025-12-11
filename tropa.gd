class_name Tropa extends CharacterBody2D
enum TropaType { KNIGHT, ARCHER }
@export var type: TropaType
@export var level: int
var hp:int
var attack:int
var target: Node2D
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
	
func build_knight(level:int):
	hp = 100
	attack = 25
	pass;

func build_archer(level: int):
	hp = 50
	attack = 20
	pass;

func add_percent_value(base:int,percent:float) -> int:
	var factor = percent / 100
	print(factor)
	return base + (base * factor)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	var direction = Input.get_vector("ui_left","ui_right","ui_up","ui_down")
	velocity = direction * 100
	move_and_collide(velocity*delta)


func _on_aim_area_body_entered(body: Node2D) -> void:
	print("entrou haaaaaa")
	if target != null:
		target = body
	pass # Replace with function body.


func _on_aim_area_body_exited(body: Node2D) -> void:
	if target != null && body == target:
		target = null
	pass # Replace with function body.
