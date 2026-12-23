extends Node


const ICON_PATH = "res://Textures/Items/Upgrades/"
const WEAPON_PATH = "res://Textures/Items/Weapons/"
const UPGRADES = {
	"icespear1": {
		"icon": "res://Textures/custom/spatula.svg",
		"displayname": "Espátula",
		"details": "Arremessa uma espátula contra um inimigo aleatório",
		"level": "Nível: 1",
		"prerequisite": [],
		"type": "weapon"
	},
	"icespear2": {
		"icon": "res://Textures/custom/spatula.svg",
		"displayname": "Espátula",
		"details": "Arremessa uma espátula adicional",
		"level": "Nível: 2",
		"prerequisite": ["icespear1"],
		"type": "weapon"
	},
	"icespear3": {
		"icon": "res://Textures/custom/spatula.svg",
		"displayname": "Espátula",
		"details": "Atravessa mais um inimigo e causa +3 de dano",
		"level": "Nível: 3",
		"prerequisite": ["icespear2"],
		"type": "weapon"
	},
	"icespear4": {
		"icon": "res://Textures/custom/spatula.svg",
		"displayname": "Espátula",
		"details": "Arremessa mais duas espátulas",
		"level": "Nível: 4",
		"prerequisite": ["icespear3"],
		"type": "weapon"
	},
	"javelin1": {
		"icon": "res://Textures/custom/skills/knife.tres",
		"displayname": "Faca de cozinha",
		"details": "Uma faca acompanha você e ataca em linha reta",
		"level": "Nível: 1",
		"prerequisite": [],
		"type": "weapon"
	},
	"javelin2": {
		"icon": "res://Textures/custom/skills/knife.tres",
		"displayname": "Faca de cozinha",
		"details": "Ataca mais um inimigo por ataque",
		"level": "Nível: 2",
		"prerequisite": ["javelin1"],
		"type": "weapon"
	},
	"javelin3": {
		"icon": "res://Textures/custom/skills/knife.tres",
		"displayname": "Faca de cozinha",
		"details": "Ataca mais um inimigo por ataque",
		"level": "Nível: 3",
		"prerequisite": ["javelin2"],
		"type": "weapon"
	},
	"javelin4": {
		"icon": "res://Textures/custom/skills/knife.tres",
		"displayname": "Faca de cozinha",
		"details": "Causa +5 de dano e aumenta o empurrão em 20%",
		"level": "Nível: 4",
		"prerequisite": ["javelin3"],
		"type": "weapon"
	},
	"tornado1": {
		"icon": "res://Textures/custom/skills/oil_tornado.tres",
		"displayname": "Tornado de óleo quente",
		"details": "Cria um tornado que segue uma direção aleatória",
		"level": "Nível: 1",
		"prerequisite": [],
		"type": "weapon"
	},
	"tornado2": {
		"icon": "res://Textures/custom/skills/oil_tornado.tres",
		"displayname": "Tornado de óleo quente",
		"details": "Cria um tornado adicional",
		"level": "Nível: 2",
		"prerequisite": ["tornado1"],
		"type": "weapon"
	},
	"tornado3": {
		"icon": "res://Textures/custom/skills/oil_tornado.tres",
		"displayname": "Tornado de óleo quente",
		"details": "Reduz a recarga em 0,5 segundo",
		"level": "Nível: 3",
		"prerequisite": ["tornado2"],
		"type": "weapon"
	},
	"tornado4": {
		"icon": "res://Textures/custom/skills/oil_tornado.tres",
		"displayname": "Tornado de óleo quente",
		"details": "Cria mais um tornado e aumenta o empurrão em 25%",
		"level": "Nível: 4",
		"prerequisite": ["tornado3"],
		"type": "weapon"
	},
	"armor1": {
		"icon": "res://Textures/custom/skills/apron.tres",
		"displayname": "Avental reforçado",
		"details": "Reduz o dano recebido em 1 ponto",
		"level": "Nível: 1",
		"prerequisite": [],
		"type": "upgrade"
	},
	"armor2": {
		"icon": "res://Textures/custom/skills/apron.tres",
		"displayname": "Avental reforçado",
		"details": "Reduz o dano recebido em 1 ponto",
		"level": "Nível: 2",
		"prerequisite": ["armor1"],
		"type": "upgrade"
	},
	"armor3": {
		"icon": "res://Textures/custom/skills/apron.tres",
		"displayname": "Avental reforçado",
		"details": "Reduz o dano recebido em 1 ponto",
		"level": "Nível: 3",
		"prerequisite": ["armor2"],
		"type": "upgrade"
	},
	"armor4": {
		"icon": "res://Textures/custom/skills/apron.tres",
		"displayname": "Avental reforçado",
		"details": "Reduz o dano recebido em 1 ponto",
		"level": "Nível: 4",
		"prerequisite": ["armor3"],
		"type": "upgrade"
	},
	"speed1": {
		"icon": "res://Textures/custom/skills/sneakers.tres",
		"displayname": "Tênis esportivo",
		"details": "Aumenta a velocidade em 50% da velocidade base",
		"level": "Nível: 1",
		"prerequisite": [],
		"type": "upgrade"
	},
	"speed2": {
		"icon": "res://Textures/custom/skills/sneakers.tres",
		"displayname": "Tênis esportivo",
		"details": "Aumenta a velocidade em 50% da velocidade base",
		"level": "Nível: 2",
		"prerequisite": ["speed1"],
		"type": "upgrade"
	},
	"speed3": {
		"icon": "res://Textures/custom/skills/sneakers.tres",
		"displayname": "Tênis esportivo",
		"details": "Aumenta a velocidade em 50% da velocidade base",
		"level": "Nível: 3",
		"prerequisite": ["speed2"],
		"type": "upgrade"
	},
	"speed4": {
		"icon": "res://Textures/custom/skills/sneakers.tres",
		"displayname": "Tênis esportivo",
		"details": "Aumenta a velocidade em 50% da velocidade base",
		"level": "Nível: 4",
		"prerequisite": ["speed3"],
		"type": "upgrade"
	},
	"tome1": {
		"icon": "res://Textures/custom/skills/burger.tres",
		"displayname": "Hambúrguer gigante",
		"details": "Aumenta o tamanho dos ataques em 10% do tamanho base",
		"level": "Nível: 1",
		"prerequisite": [],
		"type": "upgrade"
	},
	"tome2": {
		"icon": "res://Textures/custom/skills/burger.tres",
		"displayname": "Hambúrguer gigante",
		"details": "Aumenta o tamanho dos ataques em 10% do tamanho base",
		"level": "Nível: 2",
		"prerequisite": ["tome1"],
		"type": "upgrade"
	},
	"tome3": {
		"icon": "res://Textures/custom/skills/burger.tres",
		"displayname": "Hambúrguer gigante",
		"details": "Aumenta o tamanho dos ataques em 10% do tamanho base",
		"level": "Nível: 3",
		"prerequisite": ["tome2"],
		"type": "upgrade"
	},
	"tome4": {
		"icon": "res://Textures/custom/skills/burger.tres",
		"displayname": "Hambúrguer gigante",
		"details": "Aumenta o tamanho dos ataques em 10% do tamanho base",
		"level": "Nível: 4",
		"prerequisite": ["tome3"],
		"type": "upgrade"
	},
	"scroll1": {
		"icon": "res://Textures/custom/skills/coffee.tres",
		"displayname": "Café expresso",
		"details": "Reduz a recarga dos ataques em 5% do tempo base",
		"level": "Nível: 1",
		"prerequisite": [],
		"type": "upgrade"
	},
	"scroll2": {
		"icon": "res://Textures/custom/skills/coffee.tres",
		"displayname": "Café expresso",
		"details": "Reduz a recarga dos ataques em 5% do tempo base",
		"level": "Nível: 2",
		"prerequisite": ["scroll1"],
		"type": "upgrade"
	},
	"scroll3": {
		"icon": "res://Textures/custom/skills/coffee.tres",
		"displayname": "Café expresso",
		"details": "Reduz a recarga dos ataques em 5% do tempo base",
		"level": "Nível: 3",
		"prerequisite": ["scroll2"],
		"type": "upgrade"
	},
	"scroll4": {
		"icon": "res://Textures/custom/skills/coffee.tres",
		"displayname": "Café expresso",
		"details": "Reduz a recarga dos ataques em 5% do tempo base",
		"level": "Nível: 4",
		"prerequisite": ["scroll3"],
		"type": "upgrade"
	},
	"ring1": {
		"icon": "res://Textures/custom/skills/double_combo.tres",
		"displayname": "Combo duplo",
		"details": "Adiciona um ataque extra",
		"level": "Nível: 1",
		"prerequisite": [],
		"type": "upgrade"
	},
	"ring2": {
		"icon": "res://Textures/custom/skills/double_combo.tres",
		"displayname": "Combo duplo",
		"details": "Adiciona um ataque extra",
		"level": "Nível: 2",
		"prerequisite": ["ring1"],
		"type": "upgrade"
	},
	"magrela1": {
		"icon": "res://Textures/custom/skills/Gemini_Generated_Image (2).png",
		"displayname": "Magrela",
		"details": "Monta na bicicleta e aumenta a velocidade de movimento em 200%",
		"level": "Habilidade especial",
		"prerequisite": [],
		"type": "upgrade"
	},
	"food": {
		"icon": "res://Textures/custom/skills/fries.tres",
		"displayname": "Batata frita",
		"details": "Recupera 20 pontos de vida",
		"level": "N/A",
		"prerequisite": [],
		"type": "item"
	}
}

