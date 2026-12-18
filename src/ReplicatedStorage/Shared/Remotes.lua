-- Creates RemoteEvents on the server, waits for them on the client.
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local NAMES = {
	"FuelUpdate", "RefuelRequest", "BuyCar", "SpawnCar",
	"ApplyKit", "PoliceAlert", "StartRace", "RaceUpdate", "Notify",
}

local folder
if RunService:IsServer() then
	folder = Instance.new("Folder")
	folder.Name = "Remotes"
	for _, name in NAMES do
		local remote = Instance.new("RemoteEvent")
		remote.Name = name
		remote.Parent = folder
	end
	folder.Parent = ReplicatedStorage
else
	folder = ReplicatedStorage:WaitForChild("Remotes")
end

local Remotes = {}
function Remotes.Get(name)
	return folder:WaitForChild(name)
end
return Remotes
