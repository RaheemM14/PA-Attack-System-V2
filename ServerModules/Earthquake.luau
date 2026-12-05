local transparency = 0.5
local material = "SmoothPlastic"
local color = BrickColor.new("Dirt brown")
local size = Vector3.new(45, 1.5, 45)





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

	local damage = helperFuncs.CritDamage(100, 0)
	local range = 40

	templates.AoEAttack(player, properties, range, damage)

end

return Use