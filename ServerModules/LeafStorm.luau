-- SETTINGS
local color = BrickColor.new("Shamrock") 
local transparency = 0.3
local lifetime = 7
local material = "SmoothPlastic"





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
	local particlesProperties = { -- replacement for smoke
		LightEmission = 1,
		Size = NumberSequence.new(1),
		Texture = "http://www.roblox.com/asset/?id=189287371",
		Transparency = NumberSequence.new(0),
		ZOffset = 0,
		Lifetime = NumberRange.new(1, 2),
	}

	local bodyOfLoop = function(i)
		properties["Size"] = Vector3.new(math.random(7,9),math.random(7,9),math.random(7,9))
		properties["CFrame"] = player.Character.Torso.CFrame * CFrame.new(math.random(-3,3), math.random(-3,3), -7)
		local damage = helperFuncs.CritDamage(10)

		templates.SingleProjectile(player, properties, velocity, lifetime, damage, nil, nil, {particlesProperties})
	end
	helperFuncs.LoopAttack(bodyOfLoop, 13)

end

return Use