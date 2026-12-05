-- SETTINGS

local color = BrickColor.new("Pine Cone") 
local transparency = 0.3
local material = "SmoothPlastic"
local lifetime = 0.8





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player, foo, velocity)
	-- This move does a lot of damage for some reason.
	
	-- Properties setup
	local properties = {
		BrickColor = color,
		Transparency = transparency,
		Material = material
	}


	local bodyOfLoop = function(i)
		properties["Size"] = Vector3.new(math.random(18,20), math.random(12,14), 2)
		properties["CFrame"] = player.Character.Torso.CFrame * CFrame.new(0, 0, -7)
		local damage = helperFuncs.CritDamage(10, 10/9)

		templates.SingleProjectile(player, properties, velocity, lifetime, damage, nil, nil, nil, true)
	end
	helperFuncs.LoopAttack(bodyOfLoop, 11)

end

return Use