-- SETTINGS
local size = Vector3.new(16,16,16) 
local color = BrickColor.new("Institutional white")
local transparency = 0.8
local reflectance = 0
local material = "Neon"
local size2 = Vector3.new(14,14,14) 
local color2 = BrickColor.new("Pearl")
local transparency2 = 0.8
local reflectance2 = 0
local material2 = "Neon"
local lifetime = 7





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player, foo, velocity)

	local damage = helperFuncs.CritDamage(1200, 2)-1200 -- returns 1200 on 20% of the time, and 0 on the rest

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
		Brightness = 5,
		Color = Color3.new(1,1,1),
		Range = 10
	}
	local particlesProperties = { -- replacement for smoke
		Texture = "rbxassetid://254959503",
		Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.1, 0.3), NumberSequenceKeypoint.new(1, 1)}),
		Size = NumberSequence.new(10),
		Rate = 5,
		Speed = NumberRange.new(1),
		Color = ColorSequence.new(Color3.new(1,1,1))
	}


	templates.SingleProjectile(player, properties1, velocity, lifetime, damage, nil, {lightProperties}, {particlesProperties})
	templates.SingleProjectile(player, properties2, velocity, lifetime, 0)

end

return Use