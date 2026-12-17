@tool
class_name QuillDock extends Control

@export_group("Lookup")
@export var events_text: RichTextLabel
@export var variables_text: RichTextLabel
@export var entries_text: RichTextLabel
@export var action: Button



var DEBUG := QuillGConfig.create_debug("DOCK_UI", QuillGConfig.QDEBUG_LEVELS.debug)
var QLEVELS := QuillGConfig.QDEBUG_LEVELS


func update_lookup()->void:
	events_text.text = ""
	variables_text.text = ""
	entries_text.text = ""
	
	Quill._get_qconfig()
	if not Quill or Quill.current_qconfig == null:
		DEBUG.qlog("update_lookup", QLEVELS.error, " no qconfig found! ")
		return 
	
	for current_signal in Quill.current_qconfig.get_signal_list():
		var signal_name : String = current_signal.name
		if not signal_name.contains(QuillGConfig.QUILL_EVENT_PREFIX): continue
		
		events_text.text += "+ {event_name}\n".format({
			"event_name": signal_name.replace(QuillGConfig.QUILL_EVENT_PREFIX, "")
		})
	
	for current_variable in Quill.current_qconfig.get_property_list():
		var var_name : String = current_variable.name
		if not var_name.contains(QuillGConfig.QUILL_VAR_PREFIX): continue
		
		variables_text.text += "- {var_name} : {var_type} = {def_value}\n".format({
			"var_name": var_name,
			"var_type": "type",
			"def_value": Quill.current_qconfig.get_indexed(var_name)
		})
	
	for current_entry in Quill.current_qconfig.get_qmd_ref().entries:
		entries_text.text += "{name}\n".format({"name": current_entry})

func _enter_tree() -> void:
	action.pressed.connect(update_lookup)
	DEBUG.qlog("_enter_tree", QLEVELS.debug, "done!")
