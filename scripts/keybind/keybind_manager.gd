@tool
extends Node
class_name KeybindManager

enum KeybindTypes {KEYBOARD, CONTROLLER}

# KeybindTypes: Resource
const RESOURCES = {
	KeybindTypes.KEYBOARD: preload("uid://b54beah3fijba"),
	KeybindTypes.CONTROLLER: preload("uid://bo8dp6xfxxy5g"),
}
const EMPTY_ENTRY = " "

# KeybindTypes: Dictionary[String: String]
var _resource_dict: Dictionary = {}
# InputAction : [ KeybindType : KeybindName ]
# Dictionary[String: Dictionary[KeybindTypes: String]]
var _selected_keys: Dictionary = {}
var _input_actions: Array[String] = []

func _init():
	if Engine.is_editor_hint():
		_setup_resource_dict()

func _setup_input_map():
	_input_actions = []
	for prop in ProjectSettings.get_property_list():
		var prop_name: String = prop.get("name", "")
		if not prop_name.begins_with('input/'):
			continue
		prop_name = prop_name.trim_prefix('input/')
		if prop_name.begins_with("ui") or prop_name.begins_with("spacial") or _input_actions.has(prop_name):
			continue
		_input_actions.append(prop_name)
	_input_actions.sort()

func _setup_resource_dict():
	for mode in RESOURCES.keys():
		var json: JSON = RESOURCES[mode]
		if json == null or typeof(json.data) != TYPE_DICTIONARY:
			continue
		_resource_dict[mode] = json.data as Dictionary
	_setup_input_map()
	notify_property_list_changed()

func _get_property_list():
	var properties: Array[Dictionary] = []
	for i in range(len(_input_actions)):
		properties.append({
			"name": _input_actions[i],
			"type": TYPE_NIL,
			"hint_string": _input_actions[i] + "_",
			"usage": PROPERTY_USAGE_EDITOR |  PROPERTY_USAGE_GROUP
		})
		for j in len(KeybindTypes):
			properties.append({
				"name": _input_actions[i] + "_" + KeybindTypes.keys()[j],
				"type": TYPE_STRING,
				"usage": PROPERTY_USAGE_DEFAULT, 
				"hint": PROPERTY_HINT_ENUM,
				"hint_string": "%s," % [EMPTY_ENTRY] +",".join(_resource_dict[j].keys())
			})
	return properties

func _get(property):
	var path = property.split("_", true)
	if len(path) == 2 and path[0] in _input_actions and path[1] in KeybindTypes.keys():
		return _selected_keys.get(path[0], {}).get(path[1], EMPTY_ENTRY)

func _set(property, value):
	var path = property.split("_", true)
	if len(path) == 2 and path[0] in _input_actions and path[1] in KeybindTypes.keys():
		_selected_keys.get_or_add(path[0], {})[path[1]] = value
