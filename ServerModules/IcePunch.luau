-- SETTINGS
local size = Vector3.new(8,8,8) 
local color = BrickColor.new("Toothpaste")
local transparency = 0.4
local reflectance = 0
local size2 = Vector3.new(9,9,9) 
local color2 = BrickColor.new("Pastel light blue")
local transparency2 = 0.7
local reflectance2 = 0
local lifetime = 2





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player)

	local damage = helperFuncs.CritDamage(75)

	-- Properties setup
	local properties1 = {
		Size = size,
		BrickColor = color,
		Transparency = transparency,
		Reflectance = reflectance,
	}
	local properties2 = {
		Size = size2,
		BrickColor = color2,
		Transparency = transparency2,
		Reflectance = reflectance2,
	}
	local lightProperties = {
		Brightness = 1,
		Color = Color3.new(85/255, 1, 1),
		Range = 8
	}

	templates.NormalSpeedMelee(player, {properties1, properties2}, lifetime, damage, nil, {lightProperties})

end

return Use