-- Fuel drains while driving. Refuel near parts tagged "FuelStation".
local Players = game:GetService("Players")
local CollectionService = game:GetService("CollectionService")
local Shared = game.ReplicatedStorage.Shared
local Config = require(Shared.Config)
local Remotes = require(Shared.Remotes)
local DataService = require(script.Parent.DataService)

local fuel = {}
local FuelService = {}

local function getSeat(player)
	local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
	local seat = hum and hum.SeatPart
	if seat and seat:IsA("VehicleSeat") then return seat end
end

function FuelService.Init()
	local update = Remotes.Get("FuelUpdate")
	local refuel = Remotes.Get("RefuelRequest")

	Players.PlayerAdded:Connect(function(p) fuel[p] = Config.Fuel.TankSize end)
	Players.PlayerRemoving:Connect(function(p) fuel[p] = nil end)
	for _, p in Players:GetPlayers() do fuel[p] = Config.Fuel.TankSize end

	task.spawn(function()
		while true do
			task.wait(1)
			for player, amount in fuel do
				local seat = getSeat(player)
				if seat then
					local speed = seat.AssemblyLinearVelocity.Magnitude
					amount = math.max(0, amount - (Config.Fuel.BaseDrainPerSecond + speed * Config.Fuel.SpeedDrainFactor))
					fuel[player] = amount
					if amount <= 0 then seat.MaxSpeed = 0 end
				end
				update:FireClient(player, amount, Config.Fuel.TankSize)
			end
		end
	end)

	refuel.OnServerEvent:Connect(function(player)
		local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
		if not root or not fuel[player] then return end

		local near = false
		for _, station in CollectionService:GetTagged("FuelStation") do
			if (station.Position - root.Position).Magnitude <= Config.Fuel.StationRange then
				near = true
				break
			end
		end
		if not near then return end

		local missing = Config.Fuel.TankSize - fuel[player]
		local cost = math.ceil(missing * Config.Fuel.PricePerLiter)
		local profile = DataService.Get(player)
		if profile and profile.Cash >= cost and missing > 0 then
			DataService.AddCash(player, -cost)
			fuel[player] = Config.Fuel.TankSize
			local seat = getSeat(player)
			if seat then seat.MaxSpeed = 100 end
		end
	end)
end

return FuelService
