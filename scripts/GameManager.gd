extends Node


@onready var bg = $../Background
@onready var hud = $../HUD
@onready var music_sad = AudioStreamPlayer.new()
@onready var music_happy = AudioStreamPlayer.new()


var found_count := 0
var total_npcs := 2


func _ready():
# إعداد الموسيقى
music_sad.stream = load("res://assets/music_sad.ogg")
music_happy.stream = load("res://assets/music_happy.ogg")
add_child(music_sad)
add_child(music_happy)
music_sad.play()


# ضبط البداية الحزينة
bg.texture = load("res://assets/bg_sad.png") if ResourceLoader.exists("res://assets/bg_sad.png") else null
hud.get_node("Label").text = "الرحلة حزينة... ابحث عن أصحابك"


# وصل إشارات NPCs
for npc in get_tree().get_nodes_in_group("npcs"):
npc.connect("interacted", Callable(self, "_on_npc_found"))


func _on_npc_found():
found_count += 1
hud.get_node("Label").text = str(found_count) + " / " + str(total_npcs) + " تم العثور"
# كل مرة يُوجد npc، نخفف الحزن قليلًا
_update_mood(found_count / total_npcs)


func _update_mood(ratio):
# ratio: 0..1 (0=حزين، 1=سعيد)
# نغيّر لون الشاشة تدريجيًا
var rect = hud.get_node("ColorRect")
rect.color = Color(0, 0, 0, 0.6 * (1.0 - ratio))


if ratio >= 1.0:
_become_happy()


func _become_happy():
music_sad.stop()
music_happy.play()
bg.texture = load("res://assets/bg_happy.png") if ResourceLoader.exists("res://assets/bg_happy.png") else null
hud.get_node("Label").text = "وجدتهم! النهاية سعيدة ❤️"
# يمكن تشغيل أنيميشن انتهاء هنا