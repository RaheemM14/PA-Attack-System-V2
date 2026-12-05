-- SETTINGS
local size = Vector3.new(6,6,6) 
local color = BrickColor.new("Bright blue")
local transparency = 0.8
local reflectance = 0.6
local material = "Neon"
local size2 = Vector3.new(5,5,5) 
local color2 = BrickColor.new("Bright blue")
local transparency2 = 0.8
local reflectance2 = 0
local material2 = "Neon"
local lifetime = 7





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player, foo, velocity)

	local damage = helperFuncs.CritDamage(30)

	-- Properties setup
	local properties1 = {
		Size = size,
		BrickColor = color,
		Transparency = transparency,
		Reflectance = reflectance,
		Material = material,
		CFrame = player.Character.Torso.CFrame * CFrame.new(0, 0, -7)
	}
	local properties2 = {
		Size = size2,
		BrickColor = color2,
		Transparency = transparency2,
		Reflectance = reflectance2,
		Material = material2,
		CFrame = player.Character.Torso.CFrame * CFrame.new(0, 0, -7)
	}
	local lightProperties = {
		Brightness = 2,
		Color = Color3.new(85/255, 1, 1),
		Range = 8
	}
	local particlesProperties1 = { -- replacement for sparkles
		Color = ColorSequence.new(Color3.new(0, 85/255, 1)),
		SpreadAngle = Vector2.new(360, 360)
	}
	local particlesProperties2 = { -- replacement for smoke
		Texture = "rbxassetid://254959503",
		Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.1, 0.3), NumberSequenceKeypoint.new(1, 1)}),
		Size = NumberSequence.new(10),
		Rate = 5,
		Speed = NumberRange.new(1),
		Color = ColorSequence.new(Color3.new(14/255, 17/255, 62/255))
	}


	templates.SingleProjectile(player, properties1, velocity, lifetime, damage)
	templates.SingleProjectile(player, properties2, velocity, lifetime, damage, nil, {lightProperties}, {particlesProperties1, particlesProperties2})

end

return Use