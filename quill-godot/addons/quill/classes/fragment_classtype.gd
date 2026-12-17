class_name QFragmentTypeClass extends Node

## the behaviour of the fragment.
func fragment_entered(packet:QFragment)->void:
	Quill.fragment_entered.emit(packet)

## predict the next fragment after this fragement.
func fragment_exited(packet:QFragment, extra_data:Variant = {})->String:
	print("[TClass] <_exited>: links >> ", packet.links)
	return packet.links.get(0) if packet.links.size() > 0 else "" 
