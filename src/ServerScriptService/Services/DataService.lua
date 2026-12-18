-- Player cash + owned cars. In-memory with DataStore saving.
local Players = game:GetService("Players")
local DataStoreService = game:GetService("DataStoreService")
local Config = require(game.ReplicatedStorage.Shared.Config)

local store = DataStoreService:GetDataStore("HighwayLegends_v1")
local profiles = {}

local DataService = {}

function DataService.Get(player)
	return profiles[player]
end

function DataService.AddCash(player, amount)
	local p = profiles[player]
	if not p then return false end
	p.Cash += amount
	local stats = player:FindFirstChild("leaderstats")
	if stats then stats.Cash.Value = p.Cash end
	return true
end

local function load(player)
	local data
	local ok = pcall(function() data = store:GetAsync(tostring(player.UserId)) end)
	data = data or { Cash = Config.StartingCash, Cars = { "starter_hatch" } }
	profiles[player] = data

	local stats = Instance.new("Folder")
	stats.Name = "leaderstats"
	local cash = Instance.new("IntValue")
	cash.Name = "Cash"
	cash.Value = data.Cash
	cash.Parent = stats
	stats.Parent = player
	if not ok then warn("Could not load data for", player.Name) end
end

local function save(player)
	local data = profiles[player]
	if not data then return end
	pcall(function() store:SetAsync(tostring(player.UserId), data) end)
	profiles[player] = nil
end

function DataService.Init()
	Players.PlayerAdded:Connect(load)
	Players.PlayerRemoving:Connect(save)
	for _, p in Players:GetPlayers() do task.spawn(load, p) end
	game:BindToClose(function()
		for _, p in Players:GetPlayers() do save(p) end
	end)
end

return DataService
