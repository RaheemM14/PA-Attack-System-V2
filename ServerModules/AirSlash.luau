-- SETTINGS
local size = Vector3.new(1,7,7) 
local color = BrickColor.new("Light blue") 
local transparency = 0.7
local lifetime = 7
local material = "Plastic"





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player, foo, velocity)

	-- Properties setup
	local properties = {
		Size = size,
		BrickColor = color,
		Transparency = transparency,
		Material = material
	}

	local bodyOfLoop = function(i)
		properties["CFrame"] = player.Character.Torso.CFrame * CFrame.new(Vector3.new(math.random(-3, 3), math.random(-3, 3), -7))
		local damage = helperFuncs.CritDamage(5, 20/9)

		templates.SingleProjectile(player, properties, velocity, lifetime, damage, nil, nil, nil, true)
	end
	helperFuncs.LoopAttack(bodyOfLoop, 15, 0.05)

end

return Use