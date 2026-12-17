class_name EventTypeClass extends QFragmentTypeClass

func fragment_entered(packet:QFragment)->void:
	var raw_name : String = packet.data.global.name
	var evname := QuillGConfig.QUILL_QCONFIG_EVENT_TEMPLATE.format({
		"name": raw_name
	})
	
	Quill.current_qconfig.emit_signal(evname, packet.data.global.argument)
	Quill.next_frag()
