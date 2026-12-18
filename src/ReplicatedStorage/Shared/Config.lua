-- Central game settings. Change numbers here, not inside services.
return {
	StartingCash = 5000,

	Fuel = {
		TankSize = 60,          -- liters
		BaseDrainPerSecond = 0.02,
		SpeedDrainFactor = 0.0006, -- extra drain per stud/s
		PricePerLiter = 5,
		StationRange = 25,      -- studs
	},

	Police = {
		SpeedLimit = 100,       -- studs per second
		WarningSeconds = 4,     -- speeding this long starts a chase
		Fine = 500,
	},

	Race = {
		CountdownSeconds = 5,
		RewardCash = 1000,
	},
}
