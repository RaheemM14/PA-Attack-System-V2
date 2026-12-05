-- SETTINGS
local size = Vector3.new(5,5,5) 
local color = BrickColor.new("Pink")
local transparency = 0.5
local reflectance = 0
local material = "Neon"
local size2 = Vector3.new(6,6,6) 
local color2 = BrickColor.new("Carnation pink")
local transparency2 = 0.8
local material2 = "Neon"
local reflectance2 = 0
local lifetime = 2





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player)

	local damage = helperFuncs.CritDamage(70)

	-- Properties setup
	local properties1 = {
		Size = size,
		BrickColor = color,
		Transparency = transparency,
		Reflectance = reflectance,
		Material = material
	}
	local properties2 = {
		Size = size2,
		BrickColor = color2,
		Transparency = transparency2,
		Reflectance = reflectance2,
		Material = material
	}
	local lightProperties = {
		Brightness = 5,
		Color = Color3.new(1, 0, 1),
		Range = 10
	}

	templates.NormalSpeedMelee(player, {properties1, properties2}, lifetime, damage, nil, {lightProperties})

end

return Use