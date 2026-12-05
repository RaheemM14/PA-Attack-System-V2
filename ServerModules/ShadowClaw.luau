-- SETTINGS
local size = Vector3.new(8,8,8) 
local color = BrickColor.new("Bright violet")
local transparency = 0.6
local reflectance = 0
local size2 = Vector3.new(9,9,9) 
local color2 = BrickColor.new("Plum")
local transparency2 = 0.9
local reflectance2 = 0
local material = "SmoothPlastic"
local lifetime = 2





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player)

	local damage = helperFuncs.CritDamage(70, 10/7)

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
		Brightness = 1,
		Color = Color3.new(170/255, 85/255, 1),
		Range = 8
	}

	templates.NormalSpeedMelee(player, {properties1, properties2}, lifetime, damage, nil, {lightProperties})

end

return Use