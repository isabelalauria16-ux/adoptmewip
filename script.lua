RemoteEvent
Name: TradeEvent

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local TradeEvent = ReplicatedStorage:WaitForChild("TradeEvent")

local ActiveTrades = {}

TradeEvent.OnServerEvent:Connect(function(player, action, targetPlayer)

	if action == "ForceTrade" and targetPlayer and targetPlayer:IsA("Player") then
		
		print(player.Name .. " force traded with " .. targetPlayer.Name)

		-- Example trade logic
		-- You can replace this with pet/inventory swapping
		
		local playerLeaderstats = player:FindFirstChild("leaderstats")
		local targetLeaderstats = targetPlayer:FindFirstChild("leaderstats")

		if playerLeaderstats and targetLeaderstats then
			local playerCoins = playerLeaderstats:FindFirstChild("Coins")
			local targetCoins = targetLeaderstats:FindFirstChild("Coins")

			if playerCoins and targetCoins then
				-- Swap coins (example of force trade)
				local temp = playerCoins.Value
				playerCoins.Value = targetCoins.Value
				targetCoins.Value = temp
			end
		end

	end

end)

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")

local TradeEvent = ReplicatedStorage:WaitForChild("TradeEvent")

local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
	Name = "Admin Trade Panel",
	ToggleUIKeybind = "K"
})

local selectedPlayer = nil

local function GetPlayerList()
	local list = {}
	for _, plr in pairs(Players:GetPlayers()) do
		if plr ~= Players.LocalPlayer then
			table.insert(list, plr.Name)
		end
	end
	return list
end

Window:CreateDropdown({
	Name = "Select Player",
	Options = GetPlayerList(),
	Callback = function(option)
		selectedPlayer = Players:FindFirstChild(option)
	end
})

Window:CreateButton({
	Name = "Force Trade",
	Callback = function()
		if selectedPlayer then
			TradeEvent:FireServer("ForceTrade", selectedPlayer)
		end
	end
})

local Admins = {
	["xklutzu"] = true
}

if not Admins[player.Name] then
	return
end
