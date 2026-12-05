-- SETTINGS
local size = Vector3.new(5,5,5) 
local color = BrickColor.new("Bright violet")
local transparency = 0.7
local reflectance = 0
local material = "Neon"
local size2 = Vector3.new(3,3,3) 
local color2 = BrickColor.new("Really black")
local transparency2 = 0.3
local reflectance2 = 0
local material2 = "Neon"
local lifetime = 7





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player, foo, velocity)

	local damage = helperFuncs.CritDamage(40)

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
		Material = material,
		CFrame = player.Character.Torso.CFrame * CFrame.new(0, 0, -7)
	}
	local lightProperties1 = {
		Brightness = 1,
		Color = Color3.new(148/255, 1/255, 161/255),
		Range = 10
	}
	local lightProperties2 = {
		Brightness = 7,
		Color = Color3.new(37/255, 0, 56/255),
		Range = 10
	}
	local particleProperties1 = {   -- replacement for fire (primary color)
		Color = ColorSequence.new(Color3.new(85/255, 0, 127/255)),
		LightEmission = 0.6,
		LightInfluence = 1,
		Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 1.75), NumberSequenceKeypoint.new(1, 0)}),
		Texture = "http://www.roblox.com/asset/?id=16155148898",
		Lifetime = NumberRange.new(3),
		RotSpeed = NumberRange.new(-50, 50),
		Speed = NumberRange.new(3),
		Rate = 100
	}
	local particleProperties2 = {   -- replacement for fire (secondary color)
		Color = ColorSequence.new(Color3.new(170/255, 0, 1)),
		LightEmission = 0.6,
		LightInfluence = 1,
		Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0)}),
		Texture = "http://www.roblox.com/asset/?id=16155148898",
		Lifetime = NumberRange.new(3),
		RotSpeed = NumberRange.new(-50, 50),
		Speed = NumberRange.new(3),
		Rate = 100
	}


	templates.SingleProjectile(player, properties1, velocity, lifetime, damage)
	templates.SingleProjectile(player, properties2, velocity, lifetime, damage, nil, {lightProperties1, lightProperties2}, {particleProperties1, particleProperties2})
	

end

return Use