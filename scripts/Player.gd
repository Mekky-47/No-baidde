extends CharacterBody2D


@export var speed := 180.0
@export var jump_velocity := -360.0


func _physics_process(delta):
var dir = Vector2.ZERO
if Input.is_action_pressed("ui_right"):
dir.x += 1
if Input.is_action_pressed("ui_left"):
dir.x -= 1


velocity.x = dir.x * speed


if is_on_floor():
if Input.is_action_just_pressed("ui_accept"):
velocity.y = jump_velocity


velocity.y += 800 * delta
move_and_slide()


func _ready():
pass