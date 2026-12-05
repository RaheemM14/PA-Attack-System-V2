local transparency = 0.5
local material = "SmoothPlastic"
local color = BrickColor.new("Wheat")
local size = Vector3.new(10, 10, 10) -- vanilla: 45, 45, 45





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player, foo, velocity, useCount)

	-- Properties setup
	local properties = {
		Transparency = transparency,
		Material = material,
		BrickColor = color,
		Size = size
	}

	local damage = useCount*40
	local range = 10

	templates.AoEAttack(player, properties, range, damage)

end

return Use