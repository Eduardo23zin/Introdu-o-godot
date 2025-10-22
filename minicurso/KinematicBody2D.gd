extends KinematicBody2D

export var speed := 120
export var taEscondido = false

var imput_dir := Vector2.ZERO
var velocity := Vector2.DOWN

onready var _area : Area2D = $Area2D
onready var _colisao : CollisionShape2D = $CollisionShape2D

var esta_no_esconderijo = false
var esconderijo_atual : Area2D = null

func aproximou_esconderijo(area: Area2D):
	if area.is_in_group("Esconderijo"):
		esta_no_esconderijo = true
		esconderijo_atual = area
		print("Se aproximou de um esconderijo")
		
		
		
		
func afastou_esconderijo(area: Area2D):
	if area.is_in_group("Esconderijo"):
		esta_no_esconderijo = false
		esconderijo_atual = null
		print("Se afastou de um esconderijo")
	

# Called when the node enters the scene tree for the first time.
func _ready():
	_area.connect("area_entered", self, "aproximou_esconderijo")
	_area.connect("area_exited", self, "afastou_esconderijo")
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	var imput_dir = Vector2.ZERO
	imput_dir.x = Input.get_action_strength("mover_direita") - Input.get_action_strength("mover_esquerda")
	imput_dir.y = Input.get_action_strength("mover_baixo") - Input.get_action_strength("mover_cima")
	imput_dir = imput_dir.normalized()
	
	velocity.y =  imput_dir.y * speed
	velocity.x =  imput_dir.x * speed
	
	velocity = move_and_slide(velocity)
