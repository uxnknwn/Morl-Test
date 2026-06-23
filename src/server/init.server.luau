local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Items = require(ReplicatedStorage.Shared.Items)

local Buy_Remote = Instance.new("RemoteEvent")
Buy_Remote.Name = "Buy"
Buy_Remote.Parent = ReplicatedStorage

local Data: {
	[number]: {
		Coins: number,
		Inventory: { string },
	},
} = {}

local LastRequests: {
	[number]: number,
} = {}

Players.PlayerAdded:Connect(function(Player: Player)
	Data[Player.UserId] = {
		Coins = 500,
		Inventory = {},
	}
end)

Players.PlayerRemoving:Connect(function(Player: Player)
	Data[Player.UserId] = nil
	LastRequests[Player.UserId] = nil
end)

Buy_Remote.OnServerEvent:Connect(function(Player: Player, Item: string?)
	local CurrentTime = os.clock()
	local LastRequest = LastRequests[Player.UserId] or 0

	if CurrentTime - LastRequest < 0.5 then
		warn(`Sending requests too quickly`)
		return
	end

	LastRequests[Player.UserId] = CurrentTime

	if typeof(Item) ~= "string" then
		warn("Invalid item type")
		return
	end

	local ItemPrice = Items[Item]

	if not ItemPrice then
		warn("Invalid item")
		return
	end

	local PlayerData = Data[Player.UserId]

	if not PlayerData then
		warn("No player data")
		return
	end

	if PlayerData.Coins < ItemPrice then
		warn("Can't afford item")
		return
	end

	PlayerData.Coins -= ItemPrice
	table.insert(PlayerData.Inventory, Item)

	print(PlayerData)
end)
