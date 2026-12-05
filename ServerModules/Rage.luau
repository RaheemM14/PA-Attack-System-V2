-- SETTINGS
local size = Vector3.new(6,6,6) 
local color = BrickColor.new("Crimson")
local transparency = 0.4
local reflectance = 0
local size2 = Vector3.new(7,7,7) 
local color2 = BrickColor.new("Bright red")
local transparency2 = 0.7
local reflectance2 = 0
local lifetime = 2





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player, foo, bar, useCount)
	
	local damage = helperFuncs.CritDamage(useCount*20)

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
		Range = 5
	}

	templates.NormalSpeedMelee(player, {properties1, properties2}, lifetime, damage, nil, {lightProperties})

end

return Use