-- SETTINGS
local size = Vector3.new(5,5,5) 
local color = BrickColor.new("Bright Blue")
local transparency = 0.5
local reflectance = 0
local size2 = Vector3.new(6,6,6) 
local color2 = BrickColor.new("Pastel blue-green")
local transparency2 = 0.8
local reflectance2 = 0
local material = "Neon"
local lifetime = 2





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player)

	local damage = helperFuncs.CritDamage(65)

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
	local lightProperties1 = {
		Brightness = 15,
		Color = Color3.new(74/255, 152/255, 229/255),
		Range = 15
	}
	local lightProperties2 = {
		Brightness = 1,
		Color = Color3.new(85/255, 1, 1),
		Range = 5
	}
	
	templates.NormalSpeedMelee(player, {properties1, properties2}, lifetime, damage, nil, {lightProperties1, lightProperties2})

end

return Use