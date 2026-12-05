-- SETTINGS
 
local color = BrickColor.new("Teal") 
local transparency = 0.3
local material = "Neon"
local lifetime = 7





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player, foo, velocity)

	-- Properties setup
	local properties = {
		BrickColor = color,
		Transparency = transparency,
		Material = material
	}
	local lightProperties = {
		Brightness = 2,
		Color = Color3.new(0, 170/255, 1),
		Range = 10
	}

	local bodyOfLoop = function(i)
		properties["Size"] = Vector3.new(math.random(1,3),math.random(1,3),math.random(1,3))
		properties["CFrame"] = player.Character.Torso.CFrame * CFrame.new(0, 0, -7)
		local damage = helperFuncs.CritDamage(10)

		templates.SingleProjectile(player, properties, velocity, lifetime, damage, nil, {lightProperties})
	end
	helperFuncs.LoopAttack(bodyOfLoop, 9)

end

return Use