class_name GotoTypeClass extends QFragmentTypeClass

func fragment_entered(packet:QFragment)->void:
	Quill.start_at_entry(packet.data.global.entry_name)
