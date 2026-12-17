class_name SelectorTypeClass extends QFragmentTypeClass

func fragment_entered(packet:QFragment)->void:
	if packet.data.global.type.to_int() == 0:
		super.fragment_entered(packet)
		return # wait for the user response
	
	Quill.next_frag()

func fragment_exited(packet:QFragment, extra_data:Variant = {})->String:
	var QLV := QuillGConfig.QFRAG_DEBUG
	var deb := QuillGConfig.create_debug("selector", QuillGConfig.QFRAG_DEBUG_LEVEL, QuillGConfig.ENABLE_QFRAG_DEBUG)
	deb.qlog("selector|exit", QLV.input, "type is : ", packet.data.global.type.to_int())
	
	match packet.data.global.type.to_int():
		0: # type is wait
			return packet.links.get(extra_data.choice)
			
		1: # type is expression
			var idx := 0
			for expr in packet.data.global.expressions:
				if Quill.evaluate_expression(expr):
					return packet.links.get(idx)
				idx+=1
				
			deb.qlog("selector|exit", QLV.output, "all expression are false!")
			return ""
			
		2: # type is random
			var weights := []
			for i in range(0, packet.links.size()): 
				weights.append(1.0/packet.links.size())
			var idx := Quill.random.rand_weighted(weights)
			return packet.links.get(idx)
			
		_: # that's weird ...
			return "BIG_FOOT"
