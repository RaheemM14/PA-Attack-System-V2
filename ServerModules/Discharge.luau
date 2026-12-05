local transparency = 0.5
local material = "Neon"
local color = BrickColor.new("New Yeller")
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
	local lightProperties = {
		Brightness = 10,
		Color = Color3.new(1,1,0),
		Range = 20
	}
	
	local light = helperFuncs.GivePartLight(player.Character.Torso, {lightProperties})
	helperFuncs.AddToDebris(light, 3)
	
	local damage = helperFuncs.CritDamage(80, 0)
	local range = 30

	templates.AoEAttack(player, properties, range, damage)

end

return Use