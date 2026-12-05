local transparency = 0.7
local material = "SmoothPlastic"
local color = BrickColor.new("Br. yellowish green")
local size = Vector3.new(24, 24, 24)





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player, foo, velocity)

	-- Properties setup
	local properties = {
		Transparency = transparency,
		Material = material,
		BrickColor = color,
		Size = size
	}

	local damage = helperFuncs.CritDamage(90, 0)
	local range = 20

	templates.AoEAttack(player, properties, range, damage)

end

return Use