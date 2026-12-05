-- SETTINGS

local material = "Neon"
local transparency = 0.4
local reflectance = 0.4
local lifetime = 7





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player, foo, velocity)
	
	local maxSize = 13

	-- Properties setup
	local properties = {
		Transparency = transparency,
		Material = material,
		Reflectance = reflectance
	}
	local lightProperties = {
		Brightness = 10,
		Color = Color3.new(1,1,1),
		Range = 10
	}

	local bodyOfLoop = function(i)
		properties["BrickColor"] = BrickColor.Random()
		properties["Size"] = Vector3.new(maxSize-i, maxSize-i, maxSize-i)
		properties["CFrame"] = player.Character.Torso.CFrame * CFrame.new(0, 0, -7)
		local damage = helperFuncs.CritDamage(15)

		templates.SingleProjectile(player, properties, velocity, lifetime, damage, nil, {lightProperties}, nil, true)
	end
	helperFuncs.LoopAttack(bodyOfLoop, 10, 0.03)
	
	helperFuncs.StunTarget(player, 3, false)
	
end

return Use