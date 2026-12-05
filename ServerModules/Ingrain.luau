-- SETTINGS
-- These settings go unused in vanilla.
--[[
local size = Vector3.new(5,5,5) 
local color = BrickColor.new("Bright Blue")
local transparency = 0.5
local reflectance = 0
local size2 = Vector3.new(6,6,6) 
local color2 = BrickColor.new("Pastel blue-green")
local transparency2 = 0.8
local reflectance2 = 0]]
local lifetime = 10





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player)

	local speedLost = player.Character.BaseSpeed.Value/2
	local jpLost = player.Character.Humanoid.JumpPower
	helperFuncs.ChangeSpeed(player, -speedLost, 0)
	helperFuncs.ChangeJumpPower(player, -jpLost, 0)
	
	
	for i = 1, 10 do
		helperFuncs.ChangeCurrentHealth(player, 10)
		task.wait(1)
	end
	
	helperFuncs.ChangeSpeed(player, speedLost, 0)
	helperFuncs.ChangeJumpPower(player, jpLost, 0)

end

return Use