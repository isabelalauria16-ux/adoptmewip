--------------------------------------------------
-- SERVICES
--------------------------------------------------

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

--------------------------------------------------
-- REMOTE EVENT
--------------------------------------------------

local TradeEvent = ReplicatedStorage:FindFirstChild("TradeEvent")

if not TradeEvent then
	TradeEvent = Instance.new("RemoteEvent")
	TradeEvent.Name = "TradeEvent"
	TradeEvent.Parent = ReplicatedStorage
end

--------------------------------------------------
-- ADMIN LIST
--------------------------------------------------

local Admins = {
	["YourUsernameHere"] = true
}

--------------------------------------------------
-- SERVER TRADE LOGIC
--------------------------------------------------

TradeEvent.OnServerEvent:Connect(function(player, action, targetPlayer)

	if not Admins[player.Name] then
		return
	end

	if action == "ForceTrade" and targetPlayer then

		print(player.Name .. " force traded with " .. targetPlayer.Name)

		-- Example trade swap logic (change to pets/items later)

		local playerStats = player:FindFirstChild("leaderstats")
		local targetStats = targetPlayer:FindFirstChild("leaderstats")

		if playerStats and targetStats then
			local playerCoins = playerStats:FindFirstChild("Coins")
			local targetCoins = targetStats:FindFirstChild("Coins")

			if playerCoins and targetCoins then
				local temp = playerCoins.Value
				playerCoins.Value = targetCoins.Value
				targetCoins.Value = temp
			end
		end
	end

end)

--------------------------------------------------
-- CLIENT UI (Rayfield)
-- Put this in StarterPlayerScripts as LocalScript
--------------------------------------------------

if Players.LocalPlayer then

	local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

	local Window = Rayfield:CreateWindow({
		Name = "Admin Trade Panel",
		ToggleUIKeybind = "K"
	})

	local selectedPlayer = nil

	local function GetPlayers()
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
		Options = GetPlayers(),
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

end
