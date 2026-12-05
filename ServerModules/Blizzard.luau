local transparency = 0.5
local material = "Neon"
local color = BrickColor.new("Pearl")
local size = Vector3.new(30, 30, 30)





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
	
	local damage = helperFuncs.CritDamage(110, 0)
	local range = 30
	
	templates.AoEAttack(player, properties, range, damage)

end

return Use