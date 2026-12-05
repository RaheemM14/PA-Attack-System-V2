local transparency = 0.2
local material = "Neon"
local color = BrickColor.new("Deep blue")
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
	
	local damage = helperFuncs.CritDamage(math.round(150*player.Character.Humanoid.Health/player.Character.Humanoid.MaxHealth), 0)
	local range = 30


	helperFuncs.Explosion(player.Character.Torso.Position)
	
	templates.AoEAttack(player, properties, range, damage)

end

return Use