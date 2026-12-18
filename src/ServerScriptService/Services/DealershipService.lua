-- Buying cars. All checks happen on the server.
local Shared = game.ReplicatedStorage.Shared
local CarData = require(Shared.CarData)
local Remotes = require(Shared.Remotes)
local DataService = require(script.Parent.DataService)

local DealershipService = {}

local function findCar(id)
	for _, car in CarData do
		if car.Id == id then return car end
	end
end

function DealershipService.Init()
	Remotes.Get("BuyCar").OnServerEvent:Connect(function(player, carId)
		if typeof(carId) ~= "string" then return end
		local car, profile = findCar(carId), DataService.Get(player)
		if not car or not profile then return end
		if table.find(profile.Cars, carId) then return end
		if profile.Cash < car.Price then
			Remotes.Get("Notify"):FireClient(player, "Not enough cash")
			return
		end
		DataService.AddCash(player, -car.Price)
		table.insert(profile.Cars, carId)
		Remotes.Get("Notify"):FireClient(player, "Bought " .. car.Name)
	end)
end

return DealershipService
