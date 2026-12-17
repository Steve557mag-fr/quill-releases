
### RUNTIME QUILL CONFIGURATION (QCONFIG)
#	- the template can be found in the GConfig
class_name QConfig extends QConfigTemplate



##] EVENTS
signal qevent_give_item(args:String)

##] VARIABLES
var qvar_player_name := "bobo"

##] EXPRESSIONS
var expressions = {
	"68459" = qvar_player_name == "bobo"
}

##] CHARACTERS
var characters = {
	
}


##] QMD REFERENCE
func get_qmd_path()->String:
	return "res://addons/quill/examples/export.qmd"
