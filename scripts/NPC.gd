extends Node2D


signal interacted


func _ready():
$Area2D.connect("area_entered", Callable(self, "_on_area_entered"))


func _on_area_entered(area):
if area.get_parent().name.begins_with("Player") or area.get_parent() is CharacterBody2D:
emit_signal("interacted")
queue_free()