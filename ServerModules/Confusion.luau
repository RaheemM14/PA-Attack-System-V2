-- SETTINGS
local size = Vector3.new(8,8,8) 
local color = BrickColor.new("Bright violet") 
local transparency = 0.4
local material = "Neon"
local lifetime = 7





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player, foo, velocity)

	local damage = helperFuncs.CritDamage(50)

	-- Properties setup
	local properties = {
		Size = size,
		BrickColor = color,
		Transparency = transparency,
		Material = material,
		CFrame = player.Character.Torso.CFrame * CFrame.new(0, 0, -7)
	}
	local lightProperties = {
		Brightness = 5,
		Color = Color3.new(85/255, 0, 127/255),
		Range = 5
	}
	local particlesProperties = { -- replacement for sparkles
		Color = ColorSequence.new(Color3.new(144/255, 25/255, 1)),
		SpreadAngle = Vector2.new(360, 360)
	}


	templates.SingleProjectile(player, properties, velocity, lifetime, damage, nil, {lightProperties}, {particlesProperties})

end

return Use