
local Window = Rayfield:CreateWindow({
   Name = "adopt",
   Icon = 0, -- Icon in Topbar. Can use Lucide Icons (string) or Roblox Image (number). 0 to use no icon (default).
   LoadingTitle = "Rayfield Interface Suite",
   LoadingSubtitle = "by Sirius",
   ShowText = "Rayfield", -- for mobile users to unhide Rayfield, change if you'd like
   Theme = "Default", -- Check https://docs.sirius.menu/rayfield/configuration/themes

   ToggleUIKeybind = "K", -- The keybind to toggle the UI visibility (string like "K" or Enum.KeyCode)

   DisableRayfieldPrompts = false,
   DisableBuildWarnings = false -- Prevents Rayfield from emitting warnings when the script has a version mismatch with the interface.

   ConfigurationSaving = {
      Enabled = true,
      FolderName = nil, -- Create a custom folder for your hub/game
      FileName = "Big Hub"
   },

   Discord = {
      Enabled = false, -- Prompt the user to join your Discord server if their executor supports it
      Invite = "noinvitelink", -- The Discord invite code, do not include Discord.gg/. E.g. Discord.gg/ ABCD would be ABCD
      RememberJoins = true -- Set this to false to make them join the Discord every time they load it up
   },

   KeySystem = false, -- Set this to true to use our key system
   KeySettings = {
      Title = "Untitled",
      Subtitle = "Key System",
      Note = "No method of obtaining the key is provided", -- Use this to tell the user how to get a key
      FileName = "Key", -- It is recommended to use something unique, as other scripts using Rayfield may overwrite your key file
      SaveKey = true, -- The user's key will be saved, but if you change the key, they will be unable to use your script
      GrabKeyFromSite = false, -- If this is true, set Key below to the RAW site you would like Rayfield to get the key from
      Key = {"Hello"} -- List of keys that the system will accept, can be RAW file links (pastebin, github, etc.) or simple strings ("hello", "key22")
   }
})




-- ServerScriptService/TradeManager

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local TradeEvent = Instance.new("RemoteEvent")
TradeEvent.Name = "TradeEvent"
TradeEvent.Parent = ReplicatedStorage

local ActiveTrades = {}

-- Start Trade
TradeEvent.OnServerEvent:Connect(function(player, action, targetPlayer)

	if action == "StartTrade" and targetPlayer then
		ActiveTrades[player] = {
			Partner = targetPlayer,
			PlayerAccepted = false,
			PartnerAccepted = false
		}
	end

	if action == "AcceptTrade" then
		local trade = ActiveTrades[player]
		if trade then
			trade.PlayerAccepted = true

			if trade.PlayerAccepted and trade.PartnerAccepted then
				print("Trade Completed!")
				-- Give items here
			end
		end
	end

	if action == "ForceTrade" and targetPlayer then
		-- Force accept from server side
		print("Force trade triggered")
		-- Directly finalize trade
	end

end)

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local TradeEvent = ReplicatedStorage:WaitForChild("TradeEvent")

local selectedPlayer = nil

-- Populate player list
for _, player in pairs(Players:GetPlayers()) do
	if player ~= Players.LocalPlayer then
		print(player.Name)
	end
end

-- When clicking force trade button
button.MouseButton1Click:Connect(function()
	if selectedPlayer then
		TradeEvent:FireServer("ForceTrade", selectedPlayer)
	end
end)

local Admins = {
	["xklutzu"] = true
}

if action == "ForceTrade" then
	if Admins[player.Name] then
		print("Admin forced trade")
	end
end
