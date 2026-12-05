local size = Vector3.new(10, 10, 10)
local color = BrickColor.new("New Yeller")
local transparency = 0.5
local reflectance = 0
local material = "Neon"





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player)

	local stunTime = 0.9
	local effect = function() helperFuncs.ChangeMaxHealth(player, 5) helperFuncs.ChangeSpeed(player, 3, 3) end

	-- Properties setup
	local properties = {
		BrickColor = color,
		Transparency = transparency,
		Reflectance = reflectance,
		Material = material
	}
	local lightProperties = {
		Brightness = 15,
		Color = Color3.new(1,1,0),
		Range = 15
	}

	templates.SelfStun(player, properties, size, stunTime, effect, {lightProperties})

end

return Use