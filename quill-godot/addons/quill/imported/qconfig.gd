
### RUNTIME QUILL CONFIGURATION (QCONFIG)
#	- the template can be found in the GConfig
class_name QConfig extends QConfigTemplate



##] EVENTS
signal qevent_give_item(args:String)

##] VARIABLES
var qvar_player_name := "bobo"

##] EXPRESSIONS
var expressions = {

}

##] CHARACTERS
var characters = {
	"5290671498555215391":{ "description": "The player.", "name": "player", "stats": [] },
"6980459083587087429":{ "description": "A default narrator.", "name": "narrator", "stats": [] },
}


##] QMD REFERENCE
func get_qmd_path()->String:
	return "res://addons/quill/examples/export.qmd"

