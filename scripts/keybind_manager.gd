extends Node
class_name KeybindManager
var characterSet: Dictionary = Dictionary() # String: String
# Called when the node enters the scene tree for the first time.
func _ready():
	var actions: Array[StringName] = InputMap.get_actions()
	for action in actions:
		var events: Array[InputEvent] = InputMap.action_get_events(action)
		var preferred_key = null
		var preferred_joy = null
		for event in events:
			if event is InputEventKey and preferred_key == null:
				var keycode = (event as InputEventKey).keycode
				if keycode == 0:
					keycode = (event as InputEventKey).physical_keycode
				preferred_key = OS.get_keycode_string(keycode)
			elif event is InputEventJoypadButton and preferred_joy == null:
				preferred_joy = _lookup_button((event as InputEventJoypadButton).button_index)
			elif event is InputEventJoypadMotion and preferred_joy == null:
				preferred_joy = _lookup_motion((event as InputEventJoypadMotion).axis)
			else:
				continue
		characterSet[action] = [preferred_key, preferred_joy]

func _lookup_button(index: int):
	match(index):
		0:
			return "\uE001" # A, jump
		3:
			return "\uE01F" # Y, esc
		9:
			return "\uE007" # left shoulder
		10:
			return "\uE013" # right shoulder
	return null

func _lookup_motion(axis: int):
	match (axis):
		0:
			return "\uE032" # stick_l_horizontal
		1:
			return "\uE036" # stick_l_up
		2 or 3: 
			return "\uE038" # stick_r
		4:
			return "\uE015" # right trigger
		5: 
			return "\uE009" # left trigger
	return null

func getKeyMode() :
	return len(Input.get_connected_joypads()) == 0


func getAction(action: String):
	return getActionWithMode(action, getKeyMode())
	
func getActionWithMode(action: String, keyMode: bool):
	if action not in characterSet:
		return "[unknown]"
	print("keyMode: ", keyMode)
	if keyMode:
		return characterSet[action][0]
	return characterSet[action][1]
