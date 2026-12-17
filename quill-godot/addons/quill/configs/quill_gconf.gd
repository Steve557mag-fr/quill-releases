class_name QuillGConfig extends Node

##] VARIABLES
#	- FEEL FREE TO MODIFY
const ENABLE_QFRAG_DEBUG			:= true
const QFRAG_DEBUG_LEVEL				:= QFRAG_DEBUG.error

const ENABLE_QUILL_ADDON_DEBUG		:= true
const QUILL_ADDON_DEBUG_LEVEL		:= QDEBUG_LEVELS.info
const QUILL_RUNTIME_DEBUG_LEVEL		:= QDEBUG_LEVELS.debug

const ENABLE_QUILL_DOCK_DEBUG		:= true
const QUILL_DOCK_DEBUG_LEVEL		:= QDEBUG_LEVELS.info

const ENABLE_QUILL_IMPORTER_DEBUG	:= true
const QUILL_IMPORTER_DEBUG_LEVEL	:= QDEBUG_LEVELS.debug

const ENABLE_QMD_DEBUG				:= true
const QUILL_QMD_DEBUG_LEVEL			:= QDEBUG_LEVELS.debug

const QUILL_LOAD_AT_READY			:= true
const QUILL_EVENT_PREFIX			:= "qevent"
const QUILL_VAR_PREFIX				:= "qvar"

const QUILL_QCONFIG_EVENT_TEMPLATE = QUILL_EVENT_PREFIX + "_{name}"
const QUILL_QCONFIG_VAR_TEMPLATE = QUILL_VAR_PREFIX + "_{name}"

#	- FEEL FREE TO ADD YOUR CUSTOM TYPE
const QUILL_IMPORTER_FRAGMENT_TYPES := {
	EVENT		= "event",
	SELECTOR	= "selector",
	DIALOG		= "dialog",
	ENTRY		= "entry",
	GOTO		= "goto",
}
const QUILL_IMPORTER_FRAGMENT_PATH_TYPES := {
	"goto" = "res://addons/quill/classes/f_classes/goto_fclass.gd",
	"entry" = "res://addons/quill/classes/f_classes/entry_fclass.gd",
	"event" = "res://addons/quill/classes/f_classes/event_fclass.gd",
	
	"dialog" = "res://addons/quill/classes/f_classes/dialog_fclass.gd",
	"selector" = "res://addons/quill/classes/f_classes/selector_fclass.gd",
}

#const QUILL_IMPORTER_QCONFIG_FORCE_OVERWRITE	:= false
const QUILL_IMPORTER_MAX_FRAG_IN_TREE			:= 64
const QUILL_IMPORTER_OUTPATH := "res://addons/quill/imported"
const QUILL_IMPORTER_CHARACTER_TEMPLATE := """"{id}":{
	"name:"{name}",
	"description":"{descr}",
	"stats":{}
}\n
"""

const QUILL_IMPORTER_QCONFIG_TEMPLATE := """
### RUNTIME QUILL CONFIGURATION (QCONFIG)
#	- the template can be found in the GConfig
class_name QConfig extends QConfigTemplate



##] EVENTS
{events}

##] VARIABLES
{vars}

##] EXPRESSIONS
var expressions = {
{expr}
}

##] CHARACTERS
var characters = {
	{chr}
}


##] QMD REFERENCE
func get_qmd_path()->String:
	return "{qmd}"

"""


##] ENUMS
#	- FEEL FREE TO ADD DEBUG TYPES HERE -
#	- WATCH TO THE ORDER OF LEVELS -
# -!- THE FIRST LEVEL WILL BE ALWAYS 1 -!-
enum QDEBUG_LEVELS {
	# 0 == none
	debug	= 1,
	info	= 2,
	ok		= 3,
	warn	= 4,
	error	= 8
}
enum QFRAG_DEBUG {
	all		= 1,
	input	= 2,
	output	= 4,
	error	= 8,
}

static func create_debug(class_id:String = "", debug_level :int = 1, is_enabled:bool = true) -> QuillLogger:
	var logger := QuillLogger.new()
	logger.set_class_id(class_id)
	logger.set_debug_level(debug_level)
	logger.enabled = is_enabled
	return logger

static func get_qconfig_path() -> String:
	return "{OUT_PATH}/qconfig.gd".format({"OUT_PATH": QUILL_IMPORTER_OUTPATH}) 
