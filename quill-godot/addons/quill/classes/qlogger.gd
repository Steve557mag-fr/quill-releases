class_name QuillLogger extends Resource

@export var enabled : bool = true
@export var cid:String = ""

@export_storage var dlevel = 1
@export_storage var debug_levels = QuillGConfig.QDEBUG_LEVELS



func set_debug_level(new_level : int = 0, levels = null):
	debug_levels = levels if levels else debug_levels
	dlevel = new_level

func set_class_id(new_cid: String = ""):
	cid = ("/"+new_cid) if new_cid != "" else new_cid

func qlog(fid:String, level:int, ...args:Array)->void:
	if (not enabled) or level < dlevel : return
	
	print("[QUILL{CID}|{LV}] <{FID}>: {ARGS}".format({
		"LV": debug_levels.keys()[ debug_levels.values().find(level) ],
		"CID": cid,
		"FID": fid,
		"ARGS": "".join(args),
	}))
