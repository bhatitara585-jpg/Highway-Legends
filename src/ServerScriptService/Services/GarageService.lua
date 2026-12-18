-- Spawn owned cars. Car models live in ServerStorage/Cars (named by car Id).
local ServerStorage = game:GetService("ServerStorage")
local Remotes = require(game.ReplicatedStorage.Shared.Remotes)
local DataService = require(script.Parent.DataService)

local GarageService = {}
local spawned = {}

function GarageService.Init()
	Remotes.Get("SpawnCar").OnServerEvent:Connect(function(player, carId)
		if typeof(carId) ~= "string" then return end
		local profile = DataService.Get(player)
		if not profile or not table.find(profile.Cars, carId) then return end

		local template = ServerStorage.Cars:FindFirstChild(carId)
		local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
		if not template or not root then return end

		if spawned[player] then spawned[player]:Destroy() end
		local car = template:Clone()
		car:PivotTo(root.CFrame * CFrame.new(0, 3, -12))
		car.Parent = workspace
		spawned[player] = car
	end)

	Remotes.Get("ApplyKit").OnServerEvent:Connect(function(player, kitId)
		-- TODO: body kits (validate kit ownership, swap car parts)
	end)

	game.Players.PlayerRemoving:Connect(function(p)
		if spawned[p] then spawned[p]:Destroy() spawned[p] = nil end
	end)
end

return GarageService
