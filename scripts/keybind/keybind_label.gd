extends Control
@export var text: String
@export  var my_test : KeybindDropdown

func _init() -> void:
	for info in get_property_list():
		if info.name == "my_test":
			print(info)
#@onready var preceeding: Label = $TextPreceeding
#@onready var icon: Label = $Border/Icon
#@onready var following: Label = $TextFollowing
#@onready var gc = GameContainer.get_game_container(get_tree())
## @onready var actionString = gc.keybindManager.getAction(action)
## Called when the node enters the scene tree for the first time.
#func _ready():
	#var texts = text.rsplit("%kb", true, 1)
	#preceeding.text = texts[0]
	#if len(texts) > 1:
		#following.text = texts[1]
	#else:
		#following.text = ""
	#icon.text = actionString
#
## Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
	#pass
