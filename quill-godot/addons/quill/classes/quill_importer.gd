class_name QuillImporter extends EditorImportPlugin

func _get_importer_name() -> String:
	return "quill.importer_qmd"

func _get_visible_name() -> String:
	return "Quill Importer (QMD)"

func _get_recognized_extensions():
	return ["qmd"]

func _get_save_extension() -> String:
	return "res"

func _get_resource_type() -> String:
	return "Resource"

func _get_import_options(path: String, preset_index: int) -> Array[Dictionary]:
	return []

func _import(source_file: String, save_path: String, options: Dictionary, platform_variants: Array[String], gen_files: Array[String]) -> Error:
	var file := FileAccess.open(source_file, FileAccess.READ)
	if file == null:
		return FileAccess.get_open_error()
	
	var qmd = QMD.new()
	qmd.import(file)
	
	var errcode := ResourceSaver.save(qmd, "%s.%s" % [save_path, _get_save_extension()])
	if errcode != OK:
		push_warning("[QMD]: saving the import failed!\nerr_code:", errcode)
	
	#var imported_save_path := "{out_path}/{name}.{ext}".format({
	#	"out_path": QuillGConfig.QUILL_IMPORTER_OUTPATH,
	#	"name": source_file.get_file().replace(source_file.get_file().get_extension(), ""),
	#	"ext" : _get_save_extension()
	#})
	#errcode = ResourceSaver.save(qmd, "%s.%s" % [imported_save_path, _get_save_extension()])
	
	return errcode
