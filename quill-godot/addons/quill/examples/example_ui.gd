extends Control

@export_category("Quill Settings")
@export var entry_name : String = "entry_name"

@export_category("callstack")
@export var callstack_content: RichTextLabel

@export_category("dialog")
@export var dialog: Control
@export var dialog_character_name: Label
@export var dialog_content: RichTextLabel
@export var dialog_action : Button

@export_category("choices")
@export var choices: Control
@export var choices_box_container: VBoxContainer

var debug = QuillGConfig.create_debug("RUNTIME/ExampleUI", QuillGConfig.QUILL_RUNTIME_DEBUG_LEVEL, QuillGConfig.ENABLE_QUILL_ADDON_DEBUG)



func generate_choices(fragment:QFragment):
	# clear all old choices
	for choice in choices_box_container.get_children():
		choice.queue_free()
	
	# generate current choices
	for fragment_id in fragment.links:
		var choice_display : String= fragment.data.global.link_params.get(fragment_id)
		var new_choice = Button.new()
		choices_box_container.add_child(new_choice)
		new_choice.text = "> %s" % [choice_display] # feel free to make something more fancier.
		new_choice.pressed.connect(_on_choice_pressed.bind(fragment_id)) # <- here, we pass the fid.
														 # with that fid, we can call next_frag(...)
														 # However, an alternative exist 
														 # (see _on_choice_pressed)
	
	dialog_action.visible = false
	choices.visible = true

func display_dialog(fragment:QFragment):
	#A. process the content (write variables into plain text)
	var content : String = Quill.process_text(fragment.data[Quill.current_lang].content)
	#var content : String = fragment.data[Quill.current_lang].content
	
	#B. get character's name
	var character = Quill.get_character(fragment.data.global.character)
	
	#C. set the ui
	dialog_character_name.text = character.name
	dialog_content.text = content
	dialog.visible = true
	dialog_action.visible = true
	
	debug.qlog("display_dialog", QuillGConfig.QDEBUG_LEVELS.debug, "done!")



func _on_give_item(arg:String)->void:
	callstack_content.text += "give_item : {item}\n".format({"item": arg})
	pass

func _on_choice_pressed(fid:String)->void:
	choices.visible = false
	Quill.next_frag(fid)
	# An alternative is passing the choice_id : 
	# -> it's the position in the links table of the fragment. 
	# the code will be :
	#Quill.next_frag("", {choice:0|1|...})
	# And with that, we don't skip the exit of the node
	# and we don't need to know the fragment id (fid).

func _play_next_node()->void:
	Quill.next_frag()

func _play_entry_pressed()->void:
	Quill.start_at_entry(entry_name)

## when Quill say "there is no fragment anymore"
func _interpretor_ended()->void:
	dialog.visible = false
	pass

func _fragment_entered(fragment:QFragment)->void:
	debug.qlog("_fragment_entered", QuillGConfig.QDEBUG_LEVELS.info, "type >> ", fragment.type)
	match fragment.type:
		QuillGConfig.QUILL_IMPORTER_FRAGMENT_TYPES.DIALOG: # when is a dialog:
			display_dialog(fragment) # display the dialog fragment
		
		QuillGConfig.QUILL_IMPORTER_FRAGMENT_TYPES.SELECTOR: # when is a selector:
			if fragment.data.global.type.to_int() == 0: # if it's a selector/wait, 
				generate_choices(fragment) #generate the choices

func _ready() -> void:
	Quill.fragment_entered.connect(_fragment_entered)
	Quill.interpretor_ended.connect(_interpretor_ended)
	
	Quill.current_qconfig.connect_event("give_item", _on_give_item)
