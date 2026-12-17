class_name QMD extends Resource

@export var langs : PackedStringArray = []
@export var entries : Dictionary[String,String] = {}
@export var trees   : Dictionary[String, QFragTree] = {}



func import(source:FileAccess) -> void:
	var dlevels =  QuillGConfig.QDEBUG_LEVELS
	var debug = QuillGConfig.create_debug("QMD", 
		QuillGConfig.QUILL_QMD_DEBUG_LEVEL, QuillGConfig.ENABLE_QMD_DEBUG
	)
	
	var qmd_path = source.get_path()
	var document = JSON.parse_string(source.get_as_text())
	if not document:
		debug.qlog("import", dlevels.error, "json parsing failed!")
		return
	
	# auto fill:
	# |- langs
	print(document["options"]["langs"])
	langs = PackedStringArray(document["options"]["langs"])
	
	
	# generate:
	# |- trees [done]
	# |- entries [done]
	# |- events [done]
	var tid : String = "%d" % ResourceUID.create_id()
	var curr_tree : QFragTree = QFragTree.new()
	var generated_events = []
	
	for frag_id in document["fragments"]:
		var f = document["fragments"][frag_id]
		debug.qlog("import", dlevels.debug, "> {f}".format({"f": f}))
		
		if curr_tree.fragments.size() >= QuillGConfig.QUILL_IMPORTER_MAX_FRAG_IN_TREE:
			trees[tid] = curr_tree
			curr_tree = QFragTree.new()
			tid = "%d" % ResourceUID.create_id()
		
		var frag = QFragment.new()
		frag.type = f["type"]
		frag.links = PackedStringArray(f["links"])
		frag.data = f["data"]
		
		
		curr_tree.fragments[frag_id] = frag
		
		if frag.type == QuillGConfig.QUILL_IMPORTER_FRAGMENT_TYPES.EVENT:
			var ev_name = "signal {template_name}(args:String)".format({
				"template_name": QuillGConfig.QUILL_QCONFIG_EVENT_TEMPLATE,
			}).format({
				"name": frag.data["global"]["name"]
			})
			if not generated_events.has(ev_name) : generated_events.append(ev_name)
		elif frag.type == QuillGConfig.QUILL_IMPORTER_FRAGMENT_TYPES.ENTRY:
			var entry_name = frag.data["global"]["name"]
			curr_tree.entries[entry_name] = frag_id
			entries[entry_name] = tid
	
	trees[tid] = curr_tree
	
	# |- variables [done]
	# |- expressions [TODO]
	var generated_vars = []
	for var_id in document["variables"]:
		var def_value = null
		var def_value_raw = document["variables"][var_id]["value"]
		var type_value : int = document["variables"][var_id]["enum_t"]
		# str  = 0
		# bool = 1
		# int = 2
		# number = 3
		debug.qlog("import", dlevels.debug, "type of var > ", type_value)
		debug.qlog("import", dlevels.debug, "value is > ", def_value_raw)
		
		match type_value:
			0: def_value = "\"{content}\"".format({"content": def_value_raw})
			1: def_value = bool(def_value_raw)
			2:  def_value = int(def_value_raw)
			3: def_value = float(def_value)
			_: def_value = def_value_raw
		
		debug.qlog("import", dlevels.debug, "def_val is > ", def_value)
		
		
		var variable_line = "var {template_name} := {value}".format({
			"template_name": QuillGConfig.QUILL_QCONFIG_VAR_TEMPLATE,
		}).format({
			"name" : document["variables"][var_id]["name"],
			"value": def_value,
		})
		if not generated_vars.has(variable_line) : 
			generated_vars.append(variable_line)
	
	# |- characters [TODO]
	var generated_characters = []
	for character_id in document["characters"]:
		var character_data = document["characters"].get(character_id)
		print(character_id, character_data)
		generated_characters.append("\"{char_id}\":{content},".format({
			"char_id" : character_id,
			"content" : character_data
		}))
	
	# generate qconfig
	var qconfig_path = QuillGConfig.get_qconfig_path()
	var qconfig_script = GDScript.new()
	qconfig_script.source_code = QuillGConfig.QUILL_IMPORTER_QCONFIG_TEMPLATE.format({
		"events": "\n".join(generated_events),
		"vars" : "\n".join(generated_vars),
		"expr": "",
		"qmd": qmd_path,
		"chr": "\n".join(generated_characters)
	})
	
	var errcode := ResourceSaver.save(qconfig_script, QuillGConfig.get_qconfig_path())
	if errcode != OK:
		debug.qlog("import", dlevels.error, "! qconfig failed to saved (errcode: {err})".format({
			"err": errcode
		}))
	
	debug.qlog("import", dlevels.ok, "done!")
