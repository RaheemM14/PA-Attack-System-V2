-- SETTINGS

local color = BrickColor.new("Institutional white") 
local material = "Neon"
local transparency = 0.8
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
		Color = Color3.new(1, 1, 1),
		Range = 10
	}

	local bodyOfLoop = function(i)
		properties["Size"] = Vector3.new(math.random(7,9),math.random(7,9),math.random(7,9))
		properties["CFrame"] = player.Character.Torso.CFrame * CFrame.new(math.random(-3,3), math.random(-3,3), -7)
		local damage = helperFuncs.CritDamage(5)

		templates.SingleProjectile(player, properties, velocity, lifetime, damage, nil, {lightProperties})
	end
	helperFuncs.LoopAttack(bodyOfLoop, 11)

end

return Use