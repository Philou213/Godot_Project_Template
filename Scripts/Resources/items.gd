class_name Items

const imgPath : String = "res://assets/items"
const items : Dictionary = {
	"Torch": {
		"image" : imgPath+"torch.png",
		"description" : "A small light",
		"resources" : {
			Ressources.ResourceType.COAL : 3
		}
	},
	"Iron pickaxe": {
		"image" : imgPath+"pickaxe_iron.png",
		"description" : "A better pickaxe",
		"resources" : {
			Ressources.ResourceType.IRON : 2,
			Ressources.ResourceType.GOLD : 1
		}
	}
}
