local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local LocalPlayer = Players.LocalPlayer

local PlayerGui = LocalPlayer.PlayerGui
local Template = PlayerGui:WaitForChild("ScreenGui"):WaitForChild("Shop"):WaitForChild("Template") :: TextButton

local BuyRemoteEvent = ReplicatedStorage:WaitForChild("Buy") :: RemoteEvent

local Items = require(ReplicatedStorage.Shared.Items)

local function Setup_UI()
	for Name: string, Price: number in Items do
		local Button = Template:Clone()
		Button.Name = Name
		Button.Text = `{Name} - {Price} Coins`
		Button.Parent = Template.Parent

		Button.Activated:Connect(function()
			BuyRemoteEvent:FireServer(Name)
		end)
	end

	Template.Visible = false
end

Setup_UI()
