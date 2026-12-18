-- Simple HUD: fuel bar + notifications (built in code, no Studio UI needed).
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local Remotes = require(game.ReplicatedStorage.Shared.Remotes)

local HUDController = {}

function HUDController.Init()
	local gui = Instance.new("ScreenGui")
	gui.Name = "HighwayHUD"
	gui.ResetOnSpawn = false
	gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")

	local back = Instance.new("Frame")
	back.Size = UDim2.fromOffset(200, 20)
	back.Position = UDim2.new(0, 20, 1, -50)
	back.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
	back.Parent = gui

	local bar = Instance.new("Frame")
	bar.Size = UDim2.fromScale(1, 1)
	bar.BackgroundColor3 = Color3.fromRGB(255, 170, 0)
	bar.Parent = back

	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(1, 0, 0, 30)
	label.Position = UDim2.new(0, 0, 0, 10)
	label.BackgroundTransparency = 1
	label.TextColor3 = Color3.new(1, 1, 1)
	label.TextScaled = true
	label.Text = ""
	label.Parent = gui

	Remotes.Get("FuelUpdate").OnClientEvent:Connect(function(current, max)
		bar.Size = UDim2.fromScale(math.clamp(current / max, 0, 1), 1)
	end)
	local function notify(msg)
		label.Text = msg
		task.delay(4, function() if label.Text == msg then label.Text = "" end end)
	end
	Remotes.Get("Notify").OnClientEvent:Connect(notify)
	Remotes.Get("PoliceAlert").OnClientEvent:Connect(notify)

	-- Press F near a fuel station to refuel
	UserInputService.InputBegan:Connect(function(input, processed)
		if not processed and input.KeyCode == Enum.KeyCode.F then
			Remotes.Get("RefuelRequest"):FireServer()
		end
	end)
end

return HUDController
