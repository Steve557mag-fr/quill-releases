class_name QConfigTemplate extends Resource

const QLV := QuillGConfig.QDEBUG_LEVELS
var   QDEBUG := QuillGConfig.create_debug("Qconf", QLV.debug)

## return the qmd path
func get_qmd_path()->String:
	return ""

## return the qmd resource
func get_qmd_ref()->QMD:
	if get_qmd_path().is_empty() :
		QDEBUG.qlog("get_qmd_ref", QLV.error, "path is empty")
		return null
	
	var res = ResourceLoader.load("res://addons/quill/examples/export.qmd")
	return res

## disconnect [param event_call] from the event [param event_name].[br]
## [i] [param event_call]: it's the same name as inside the event fragment.
func disconnect_event(event_name:String, event_call:Callable):
	if not has_signal(event_name):
		QDEBUG.qlog("connect_event", QLV.error,
			 "event not found! (event_name: %s)" % [event_name]
		)
		return
	
	
	disconnect(event_name, event_call)
	QDEBUG.qlog("connect_event", QLV.ok, 
		"event disconnected! (event_name: %s)" % [event_name]
	)

## connect [param event_call] to the event [param event_name].[br]
## [note] it's the same name as inside the event fragment.
func connect_event(event_name:String, event_call:Callable, event_flag := 0):
	var evcompleted = QuillGConfig.QUILL_QCONFIG_EVENT_TEMPLATE.format({"name":event_name})
	if not has_signal(evcompleted):
		QDEBUG.qlog("connect_event", QLV.error,
			 "event not found! (event_name: %s)" % [event_name]
		)
		return
	
	connect(evcompleted, event_call, event_flag)
	QDEBUG.qlog("connect_event", QLV.ok, 
		"event connected! (event_name: %s)" % [event_name]
	)
