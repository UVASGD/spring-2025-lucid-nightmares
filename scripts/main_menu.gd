extends CanvasLayer

var firstLevel = preload("uid://bvv0kvxphwhqp")
var credits = preload("uid://chn82e6ce6ssa") # credit scene
var gameContainer = preload("uid://ck1iqje3v7oa4")
@onready var audioPlayer = $AudioStreamPlayer
@onready var fadeRect = $FadeRect
@onready var focusStart = $VBoxContainer/FocusStart


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	fadeRect.visible = true
	var tween = create_tween()
	tween.tween_property(fadeRect, "modulate", Color(1, 1, 1, 0), 1.0)
	focusStart.grab_focus.call_deferred()
	


func _on_play_button_pressed() -> void:
	PlayerGlobalVars.interactLectern = false
	PlayerGlobalVars.respawnPoint = Vector2.ZERO
	PlayerGlobalVars.firstLoad = true
	
	var tween = create_tween()
	tween.tween_property(audioPlayer, "volume_db", -80, 1.0)
	var tween2 = create_tween()
	tween2.tween_property(fadeRect, "modulate", Color(1, 1, 1, 0.75), 1.0)
	await get_tree().create_timer(1.0).timeout
	
	GameContainer.get_game_container(get_tree()).loadScene(firstLevel)


func _on_credits_button_pressed() -> void:
	GameContainer.get_game_container(get_tree()).loadScene(credits)


func _on_quit_button_pressed() -> void:
	get_tree().quit()
