@tool class_name QuillALClass extends Node

const QLV		:= QuillGConfig.QDEBUG_LEVELS
var   QDEBUG	:= QuillGConfig.create_debug("RUNTIME", QuillGConfig.QUILL_RUNTIME_DEBUG_LEVEL)

const LOAD_AT_READY := QuillGConfig.QUILL_LOAD_AT_READY
const QCONFIG_PATH := "res://addons/quill/imported/qconfig.gd"
var current_qconfig : QConfigTemplate = null
var current_lang : String = "enGB"
var random := RandomNumberGenerator.new()

var _current_tree : QFragTree
var _currrent_fragment : QFragment
var _current_fclasses : Dictionary[String, QFragmentTypeClass] 

## when the QConfig is loaded.
signal loaded

## when Quill entered a new fragment. Pass the fragment in input.
signal fragment_entered(fragment:QFragment)

## when Quill exit the sequence of fragment (when no node was found).
signal interpretor_ended

## Make Quill start the reading of the fragments, at a specified [member entry_name].
##
## return if the reading was sucessful.
func start_at_entry(entry_name : String)->bool:
	if not current_qconfig:
		QDEBUG.qlog("start_at_entry", QLV.error, "no qconfig <found|loaded> !")
		return false
	
	var ref := current_qconfig.get_qmd_ref()
	if ref == null:
		QDEBUG.qlog("start_at_entry", QLV.error, "qmd not found! ref is null")
		return false
	
	var entry_qtree_id :String= ref.entries.get(entry_name, "")
	if entry_qtree_id.is_empty():
		QDEBUG.qlog("start_at_entry", QLV.warn, "tree not found ! (entry_name:%s)" % [entry_name])
		return false
	
	var entry_qfrag_id :String= ref.trees[entry_qtree_id].entries.get(entry_name, "")
	if entry_qfrag_id.is_empty():
		QDEBUG.qlog("start_at_entry", QLV.warn, "frag not found ! (entry_name:%s)" % [entry_name])
		return false
	
	_current_tree = ref.trees.get(entry_qtree_id, null)
	QDEBUG.qlog("start_at_entry", QLV.ok, "done!")
	next_frag(entry_qfrag_id)
	
	return true

## [tip] The main function of Quill lifecycle. Use it for moving between fragments [/tip]
##
## [note] If [member fragment_id] is not empty, the fragment will be the specified fragment.
##
## Quill will read the next fragment. 
## The next fragment is predicted with the [method on_exit] method of the current fragment.
func next_frag(fragment_id:String = "", extra_data : Variant = {})->void:
	if fragment_id.is_empty():
		if _currrent_fragment == null: return
		
		# check for the next frag
		QDEBUG.qlog("next_frag", QLV.debug, "predict the next one")
		var frag_class : QFragmentTypeClass = resolve_type(_currrent_fragment.type)
		var predicted_fid := frag_class.fragment_exited(_currrent_fragment, extra_data)
		
		QDEBUG.qlog("next_frag", QLV.debug, "predicted is : %s" % [predicted_fid])
		if predicted_fid.is_empty():
			QDEBUG.qlog("next_frag", QLV.info, "no fragment ; this is the end")
			_currrent_fragment = null
			interpretor_ended.emit()
			return
		
		if not _current_tree.fragments.has(predicted_fid):
			QDEBUG.qlog("next_frag", QLV.error, "no fragment found in the current tree! (fid:%s)"%[predicted_fid])
			return
		
		_currrent_fragment = _current_tree.fragments.get(predicted_fid)
		
	else:
		if not _current_tree.fragments.has(fragment_id):
			QDEBUG.qlog("next_frag", QLV.error, "fragement not found ! (fid:%s)" % [fragment_id])
			return
			
		_currrent_fragment = _current_tree.fragments.get(fragment_id)
	
	QDEBUG.qlog("next_frag", QLV.debug, "fragement found ! (fid:%s)" % [_currrent_fragment])
	var frag_class : QFragmentTypeClass = resolve_type(_currrent_fragment.type)
	frag_class.fragment_entered(_currrent_fragment)

## return a table with :
##
## [member name]  : name of the character
## [member descr] : description of the character
## [warning] [member stats] : statistics (not implemented) [/warning]
func get_character(character_id:String) -> Variant:
	if current_qconfig["characters"].has(character_id): 
		return current_qconfig["characters"].get(character_id)
	else : return null

func process_text(source:String)->String:
	var regex : RegEx = RegEx.create_from_string("@\\{(\\w+)\\}")
	var matchs = regex.search_all(source)
	QDEBUG.qlog("process_text", QLV.debug, "source is : ", source)
	QDEBUG.qlog("process_text", QLV.debug, "count of refs : ", matchs.size())
	
	var f_source := source
	var rmatch := regex.search(f_source)
	var LIMIT_MAX_MATCH := 128
	while rmatch and LIMIT_MAX_MATCH > 0:
		QDEBUG.qlog("process_text", QLV.debug, "> ", rmatch.get_string(1))
		var st := rmatch.get_start()
		var ed := rmatch.get_end()
		var var_name := QuillGConfig.QUILL_QCONFIG_VAR_TEMPLATE.format({
			"name": rmatch.get_string(1)
		})
		
		f_source = f_source.erase(st, ed-st)
		f_source = f_source.insert(st, Quill.current_qconfig.get(var_name))
		QDEBUG.qlog("process_text", QLV.debug, "f_source: ", f_source)
		
		rmatch = regex.search(f_source)
		LIMIT_MAX_MATCH -= 1
	
	return f_source

### --- PRIVATE FUNC --- ###

func resolve_type(frag_type:String)->QFragmentTypeClass:
	if _current_fclasses.has(frag_type) : return _current_fclasses.get(frag_type)
	else: return null

func _build_f_classes():
	_current_fclasses = {}
	
	for key:String in QuillGConfig.QUILL_IMPORTER_FRAGMENT_TYPES.values():
		_current_fclasses[key] = load(
			QuillGConfig.QUILL_IMPORTER_FRAGMENT_PATH_TYPES[key]
		).new()
		QDEBUG.qlog("_build_f_classes", QLV.debug, "new fclass added! (fclass_id:%s)" % [key])
	
	QDEBUG.qlog("_build_f_classes", QLV.ok, "done!")

func _load_quill():
	_get_qconfig()
	_build_f_classes()
	QDEBUG.qlog("_load_quill", QLV.ok, "loaded!")
	loaded.emit()

func _get_qconfig():
	
	if not FileAccess.file_exists(QCONFIG_PATH):
		QDEBUG.qlog("get_config", QLV.error, "qconfig not found at : ", QCONFIG_PATH)
		return
	
	var classq = load(QuillGConfig.get_qconfig_path())
	current_qconfig = classq.new()
	QDEBUG.qlog("get_config", QLV.info, "qconfig : ", current_qconfig is QConfigTemplate)

func _ready() -> void:
	if LOAD_AT_READY : _load_quill()
