extends Node2D
## Pantalla jugable: lleva la caja al otro lado de la rampa esquivando el pendulo.
## A/D o flechas = mover, Espacio = saltar, R = reiniciar.

@export var fuerza_mov: float = 2000.0
@export var vel_max: float = 260.0
@export var impulso_salto: float = 420.0

@onready var caja: RigidBody2D = $Caja
@onready var pendulo: RigidBody2D = $Pendulo
@onready var articulacion: PinJoint2D = $Articulacion
@onready var brazo: Line2D = $Brazo
@onready var meta: Area2D = $Meta
@onready var mensaje: Label = $Mensaje
@onready var reloj: Label = $Reloj

var tiempo: float = 0.0
var ganado: bool = false
var muerto: bool = false

func _ready() -> void:
	meta.body_entered.connect(_on_meta_body_entered)
	caja.body_entered.connect(_on_caja_body_entered)
	mensaje.text = ""

func _physics_process(delta: float) -> void:
	if ganado or muerto:
		return
	tiempo += delta
	var dir: float = Input.get_axis("ui_left", "ui_right")
	if Input.is_physical_key_pressed(KEY_A):
		dir -= 1.0
	if Input.is_physical_key_pressed(KEY_D):
		dir += 1.0
	dir = clampf(dir, -1.0, 1.0)
	if dir != 0.0 and caja.linear_velocity.x * dir < vel_max:
		caja.apply_central_force(Vector2(dir * fuerza_mov, 0.0))
	if _en_suelo() and (Input.is_action_just_pressed("ui_accept") or Input.is_physical_key_pressed(KEY_SPACE)):
		caja.apply_central_impulse(Vector2(0.0, -impulso_salto))

func _process(_delta: float) -> void:
	brazo.points = PackedVector2Array([articulacion.position, pendulo.position])
	reloj.text = "Tiempo: %.1f s" % tiempo

func _en_suelo() -> bool:
	return caja.get_colliding_bodies().size() > 0 and absf(caja.linear_velocity.y) < 120.0

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo and event.physical_keycode == KEY_R:
		get_tree().reload_current_scene()

func _on_meta_body_entered(body: Node) -> void:
	if body == caja and not ganado and not muerto:
		ganado = true
		mensaje.text = "¡Lo conseguiste en %.1f s!\nR para repetir" % tiempo

func _on_caja_body_entered(body: Node) -> void:
	# Las pelotas estan en el grupo "mortal": si tocan la caja, pierdes.
	if body.is_in_group("mortal") and not ganado and not muerto:
		muerto = true
		mensaje.text = "¡Te ha aplastado una pelota!\nR para reintentar"
