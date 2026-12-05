local size = Vector3.new(10, 10, 10)
local color = BrickColor.new("Medium stone grey")
local transparency = 0
local reflectance = 0.6
local material = "Metal"





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player)

	local stunTime = 0.9
	local effect = function() helperFuncs.ChangeMaxHealth(player, 20) end

	-- Properties setup
	local properties = {
		BrickColor = color,
		Transparency = transparency,
		Reflectance = reflectance,
		Material = material
	}
	local lightProperties = {
		Brightness = 1,
		Color = Color3.new(1,1,1),
		Range = 1
	}

	templates.SelfStun(player, properties, size, stunTime, effect, {lightProperties})

end

return Use