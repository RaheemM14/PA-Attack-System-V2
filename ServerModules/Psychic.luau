-- SETTINGS

local color = BrickColor.new("Bright violet") 
local transparency = 0.4
local lifetime = 7





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player, foo, velocity)

	-- Properties setup
	local properties = {
		BrickColor = color,
		Transparency = transparency
	}
	local lightProperties = {
		Brightness = 15,
		Color = Color3.new(85/255, 0, 127/255),
		Range = 15
	}
	local particlesProperties = { -- replacement for sparkles
		Color = ColorSequence.new(Color3.new(144/255, 25/255, 1)),
		SpreadAngle = Vector2.new(360, 360)
	}


	local bodyOfLoop = function(i)
		properties["Size"] = Vector3.new(math.random(2,6),math.random(2,6),math.random(2,6))
		properties["CFrame"] = player.Character.Torso.CFrame * CFrame.new(0, 0, -7)
		local damage = helperFuncs.CritDamage(10)

		templates.SingleProjectile(player, properties, velocity, lifetime, damage, nil, {lightProperties}, {particlesProperties})
	end
	helperFuncs.LoopAttack(bodyOfLoop, 9)

end

return Use