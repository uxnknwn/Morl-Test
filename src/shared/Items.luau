local Items: { [string]: number } = {
	["Carrot"] = 500,
	["Bomb"] = 5,
	["Peach"] = 123,
	["Arrow"] = 1123,
}

return table.freeze(Items)
