class_name SelectorTypeClass extends QFragmentTypeClass

func fragment_exited(packet:QFragment, extra_data:Variant = {})->String:
	match packet.data.global.type:
		0: # type is wait
			return packet.links.get(extra_data.choice)
		1: # type is expression
			return ""
		2: # type is expression
			return ""
		_:
			return ""
