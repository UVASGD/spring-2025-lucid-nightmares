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
# InputAction : [ KeybindType : KeybindName ]
# Dictionary[String: Dictionary[KeybindTypes: String]]
var selected_keys: Dictionary = {}

var input_actions: Array[String] = []

func _setup_input_map():
	input_actions = []
	for prop in ProjectSettings.get_property_list():
		var name: String = prop.get("name", "")
		if not name.begins_with('input/'):
			continue
		name = name.trim_prefix('input/')
		if name.begins_with("ui") or name.begins_with("spacial") or input_actions.has(name):
			continue
		input_actions.append(name)
	input_actions.sort()

func _setup_resource_dict():
	for mode in resources.keys():
		var json: JSON = resources[mode]
		if json == null or typeof(json.data) != TYPE_DICTIONARY:
			continue
		resource_dict[mode] = json.data as Dictionary
	input_actions = _setup_input_map()
	notify_property_list_changed()

func _get_property_list():
	var properties: Array[Dictionary] = []
	for i in range(len(input_actions)):
		properties.append({
			"name": input_actions[i],
			"type": TYPE_NIL,
			"usage": PROPERTY_USAGE_GROUP
		})
		for j in len(KeybindTypes):
			properties.append({
				"name": KeybindTypes.keys()[j],
				"type": TYPE_STRING,
				"usage": PROPERTY_USAGE_DEFAULT, 
				"hint": PROPERTY_HINT_ENUM,
				"hint_string": ",".join(resource_dict[j].keys())
			})
	return properties

func _get(property):
	var path = property.split("/")
	if len(path) == 2 and path[0] in input_actions and path[1] in KeybindTypes.keys():
		if path[0] in selected_keys:
			return selected_keys[path[0]][path[1]]

func _set(property, value):
	var path = property.split("/")
	if len(path) == 2 and path[0] in input_actions and path[1] in KeybindTypes.keys():
		selected_keys[path[0]][path[1]] = value

func _init():
	_setup_resource_dict()
