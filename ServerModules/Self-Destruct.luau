local transparency = 0.5
local material = "SmoothPlastic"
local color = BrickColor.new("Bright orange")
local size = Vector3.new(45, 45, 45)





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

	local damage = helperFuncs.CritDamage(200, 0)
	local range = 40


	helperFuncs.Explosion(player.Character.Torso.Position)

	templates.AoEAttack(player, properties, range, damage)
	
	helperFuncs.ChangeCurrentHealth(player, -player.Character.Humanoid.Health+1)

end

return Use