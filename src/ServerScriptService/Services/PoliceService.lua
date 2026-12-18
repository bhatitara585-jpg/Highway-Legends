-- Speeding detection. Police AI chase is a TODO for the next step.
local Players = game:GetService("Players")
local Config = require(game.ReplicatedStorage.Shared.Config)
local Remotes = require(game.ReplicatedStorage.Shared.Remotes)
local DataService = require(script.Parent.DataService)

local PoliceService = {}
local speedingTime = {}

function PoliceService.Init()
	local alert = Remotes.Get("PoliceAlert")
	task.spawn(function()
		while true do
			task.wait(0.5)
			for _, player in Players:GetPlayers() do
				local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
				local seat = hum and hum.SeatPart
				if seat and seat:IsA("VehicleSeat") and seat.AssemblyLinearVelocity.Magnitude > Config.Police.SpeedLimit then
					speedingTime[player] = (speedingTime[player] or 0) + 0.5
					if speedingTime[player] >= Config.Police.WarningSeconds then
						speedingTime[player] = 0
						alert:FireClient(player, "Police chase started! Slow down or escape.")
						-- TODO: spawn police AI cars chasing this player
					end
				else
					speedingTime[player] = 0
				end
			end
		end
	end)
end

return PoliceService
