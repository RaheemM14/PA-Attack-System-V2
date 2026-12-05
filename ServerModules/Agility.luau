local size = Vector3.new(10, 10, 10)
local color = BrickColor.new("Cyan")
local transparency = 0.5
local reflectance = 0
local material = "Neon"





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player)

	local stunTime = 0.5
	local effect = function() helperFuncs.ChangeSpeed(player, 6, 6) end

	-- Properties setup
	local properties = {
		BrickColor = color,
		Transparency = transparency,
		Reflectance = reflectance,
		Material = material
	}
	local lightProperties = {
		Brightness = 5,
		Color = Color3.new(0,0,1),
		Range = 5
	}

	templates.SelfStun(player, properties, size, stunTime, effect, {lightProperties})

end

return Use