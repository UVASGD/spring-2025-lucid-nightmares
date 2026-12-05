@tool
extends Node
class_name KeybindManager

enum KeybindTypes {KEYBOARD, CONTROLLER}

# KeybindTypes: Resource
var resources = {
	KeybindTypes.KEYBOARD: preload("uid://b54beah3fijba"),
	KeybindTypes.CONTROLLER: preload("uid://bo8dp6xfxxy5g"),
}
# KeybindTypes: Dictionary[String: String]
var resource_dict: Dictionary = {}
# Dictionary[String: Dictionary[KeybindTypes: String]]
var selected_keys: Array[Dictionary] = []

var input_actions: Array[StringName] = []

func _init():
	_setup_resource_dict()

func _setup_resource_dict():
	for mode in resources.keys():
		var json: JSON = resources[mode]
		if json == null or typeof(json.data) != TYPE_DICTIONARY:
			continue
		resource_dict[mode] = json.data as Dictionary
	input_actions = []
	for action in InputMap.get_actions():
		if not action.begins_with("ui"):
			input_actions.append(action)
	notify_property_list_changed()

func _get_property_list():
	if not Engine.is_editor_hint():
		return
	var properties: Array[Dictionary] = []
	var inputs_type_str = "%d/%d:%s" % [TYPE_INT, PROPERTY_HINT_ENUM, ",".join(input_actions)]
	var keys_type_str = "%d/%d:%s" % [TYPE_INT, PROPERTY_HINT_ENUM, ",".join(resource_dict.keys())]
	var dict_type_str = "%d/%d:%s;%s" % [TYPE_STRING, PROPERTY_HINT_TYPE_STRING, inputs_type_str, keys_type_str]
	properties.append({
		"name": "selected_keys",
		"type": TYPE_STRING,
		"usage": PROPERTY_USAGE_DEFAULT, 
		"hint": PROPERTY_HINT_ARRAY_TYPE,
		"hint_string": dict_type_str
	})
	return properties

func _get(property):
	if property == "selected_keys":
		return selected_keys

func _set(property, value):
	if property == "selected_keys":
		selected_keys = value
	 #@export_custom(PROPERTY_HINT_INPUT_NAME) var my_input
