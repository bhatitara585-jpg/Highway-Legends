-- Client entry point.
local Controllers = script.Parent:WaitForChild("Controllers")
for _, name in { "HUDController" } do
	local ok, controller = pcall(require, Controllers:WaitForChild(name))
	if ok and controller.Init then controller.Init() end
end
