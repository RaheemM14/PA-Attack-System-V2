-- SETTINGS
local size = Vector3.new(7,7,7) 
local color = BrickColor.new("Br. yellowish orange")
local transparency = 0.7
local reflectance = 0
local material = "Neon"
local size2 = Vector3.new(5,5,5) 
local color2 = BrickColor.new("Bright yellow")
local transparency2 = 0.3
local reflectance2 = 0
local material2 = "Neon"
local lifetime = 7





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player, foo, velocity)

	local damage = helperFuncs.CritDamage(60)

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
		Color = Color3.new(1,1,0),
		Range = 10
	}


	templates.SingleProjectile(player, properties1, velocity, lifetime, damage)
	templates.SingleProjectile(player, properties2, velocity, lifetime, damage, nil, {lightProperties})

end

return Use