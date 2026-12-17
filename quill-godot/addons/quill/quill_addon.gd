@tool class_name QuillAddon extends EditorPlugin

const QLV := QuillGConfig.QDEBUG_LEVELS
var   QDEBUG := QuillGConfig.create_debug("", QLV.debug)

var _dock_editor : EditorDock
const TOGGLE_DOCK_AT_START := true
const DOCK_CONTROL := preload("res://addons/quill/ui/dock_quill.tscn")

var _importer : QuillImporter

const QUILL_CLASS_PATH  		:= "res://addons/quill/classes/quill_global.gd"
var QUILL_MENU_ITEMS : Dictionary[String, Callable] = {
	"Toggle Menu"    : _toggle_dock,
	"Reload Menu"    : _reload_dock,
	"Reload GConfig" : _reload_gconfig,
}



func _toggle_dock(force_close:bool = false)->void:
	if _dock_editor.visible or force_close:
		_dock_editor.close()
		QDEBUG.qlog("toggle_dock", QLV.debug, "closed!")
		return
	
	_dock_editor.open()
	QDEBUG.qlog("toggle_dock", QLV.debug, "opened!")

func _reload_gconfig()->void:
	remove_autoload_singleton("Quill")
	add_autoload_singleton("Quill", QUILL_CLASS_PATH)

func _reload_dock()->void:
	if _dock_editor :
		_toggle_dock(true)
		_dock_editor.queue_free()
		remove_dock(_dock_editor)
	
	QDEBUG.qlog("reload_dock", QLV.debug, "constructing new dock")
	var dock_control := DOCK_CONTROL.instantiate()
	
	_dock_editor = EditorDock.new()
	_dock_editor.title = "Quill"
	_dock_editor.default_slot = EditorDock.DOCK_SLOT_LEFT_BR
	_dock_editor.available_layouts = EditorDock.DOCK_LAYOUT_VERTICAL | EditorDock.DOCK_LAYOUT_FLOATING
	
	_dock_editor.add_child(dock_control)
	add_dock(_dock_editor)
	QDEBUG.qlog("reload_dock", QLV.debug, "done!")

func _remove_dock()->void:
	remove_dock(_dock_editor)
	_dock_editor.queue_free()



func _enable_plugin() -> void:
	add_autoload_singleton("Quill", QUILL_CLASS_PATH)

func _disable_plugin() -> void:
	remove_autoload_singleton("Quill")
	
	for key in QUILL_MENU_ITEMS.keys():
		remove_tool_menu_item(key)
	
	if _importer: remove_import_plugin(_importer)
	if _dock_editor: _remove_dock()

func _enter_tree() -> void:
	# create the dock + tool_menu
	for key in QUILL_MENU_ITEMS.keys():
		add_tool_menu_item(key, QUILL_MENU_ITEMS[key])
	
	_reload_dock()
	if not TOGGLE_DOCK_AT_START: _toggle_dock()
	
	_importer = QuillImporter.new()
	add_import_plugin(_importer, true)
