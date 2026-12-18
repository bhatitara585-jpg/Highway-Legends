-- Racing. Tracks: Workspace/Races/<Track>/ with Parts named "1","2","3"... (checkpoints).
local Config = require(game.ReplicatedStorage.Shared.Config)
local Remotes = require(game.ReplicatedStorage.Shared.Remotes)
local DataService = require(script.Parent.DataService)

local RaceService = {}

function RaceService.Init()
	Remotes.Get("StartRace").OnServerEvent:Connect(function(player, trackName)
		if typeof(trackName) ~= "string" then return end
		local races = workspace:FindFirstChild("Races")
		local track = races and races:FindFirstChild(trackName)
		if not track then return end

		local update = Remotes.Get("RaceUpdate")
		for i = Config.Race.CountdownSeconds, 1, -1 do
			update:FireClient(player, "countdown", i)
			task.wait(1)
		end
		update:FireClient(player, "go")

		local startTime, total = os.clock(), #track:GetChildren()
		for i = 1, total do
			local checkpoint = track:FindFirstChild(tostring(i))
			if not checkpoint then break end
			local reached = false
			local conn = checkpoint.Touched:Connect(function(hit)
				if hit:IsDescendantOf(player.Character) or (hit.Parent and hit.Parent:IsA("Model") and hit:IsA("BasePart") and player.Character and player.Character:FindFirstChildOfClass("Humanoid") and player.Character.Humanoid.SeatPart and hit:IsDescendantOf(player.Character.Humanoid.SeatPart.Parent)) then
					reached = true
				end
			end)
			repeat task.wait(0.1) until reached
			conn:Disconnect()
			update:FireClient(player, "checkpoint", i, total)
		end

		local finishTime = os.clock() - startTime
		DataService.AddCash(player, Config.Race.RewardCash)
		update:FireClient(player, "finish", finishTime)
	end)
end

return RaceService
