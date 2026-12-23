extends TextureRect


var upgrade = null
func _ready():
	if upgrade != null:
		if upgrade == "magrela":
			var magrela_icon = AtlasTexture.new()
			magrela_icon.atlas = load(UpgradeDb.UPGRADES[upgrade]["icon"])
			magrela_icon.region = Rect2(0, 0, 432, 520)
			$ItemTexture.texture = magrela_icon
		else:
			$ItemTexture.texture = load(UpgradeDb.UPGRADES[upgrade]["icon"])
