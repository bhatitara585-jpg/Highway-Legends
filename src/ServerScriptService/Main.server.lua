-- Server entry point. Starts every service.
local Services = script.Parent:WaitForChild("Services")

local order = { "DataService", "FuelService", "DealershipService", "GarageService", "PoliceService", "RaceService" }
for _, name in order do
	local ok, service = pcall(require, Services:WaitForChild(name))
	if ok and service.Init then
		service.Init()
		print("[Highway Legends] started " .. name)
	else
		warn("[Highway Legends] failed to start " .. name, service)
	end
end
