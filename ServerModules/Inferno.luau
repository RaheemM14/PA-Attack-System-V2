-- SETTINGS
local size = Vector3.new(13,13,13) 
local color = BrickColor.new("Really red")
local transparency = 0.8
local reflectance = 0
local material = "Neon"
local size2 = Vector3.new(11,11,11) 
local color2 = BrickColor.new("New Yeller")
local transparency2 = 0.4
local reflectance2 = 0
local material2 = "Neon"
local lifetime = 7





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player, foo, velocity)

	local damage = helperFuncs.CritDamage(100)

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
		Color = Color3.new(37/255, 0, 56/255),
		Range = 10
	}
	local particleProperties = {
		Color = ColorSequence.new(Color3.new(1, 105/255, 19/255), Color3.new(1,1,127/255)),
		LightEmission = 0.1,
		Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0)}),
		Texture = "http://www.roblox.com/asset/?id=242102147",
		Transparency = NumberSequence.new(0.2),
		ZOffset = 0 
	}


	templates.SingleProjectile(player, properties1, velocity, lifetime, damage)
	templates.SingleProjectile(player, properties2, velocity, lifetime, damage, nil, {lightProperties}, {particleProperties})

end

return Use