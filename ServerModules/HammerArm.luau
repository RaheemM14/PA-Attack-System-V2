-- SETTINGS
local size = Vector3.new(8,8,8) 
local color = BrickColor.new("Really red")
local transparency = 0.5
local material = "Corroded Metal"
local reflectance = 0
local size2 = Vector3.new(9,9,9) 
local material2 = "Corroded Metal"
local color2 = BrickColor.new("Burgundy")
local transparency2 = 0.8
local reflectance2 = 0
local lifetime = 2





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player, foo, bar, useCount)

	local damage = helperFuncs.CritDamage(100)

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
		Material = material2
	}
	local lightProperties = {
		Brightness = 5,
		Color = Color3.new(170/255, 0, 0),
		Range = 10
	}
	
	if useCount<6 then helperFuncs.ChangeSpeed(player, -2, 0) end

	templates.NormalSpeedMelee(player, {properties1, properties2}, lifetime, damage, nil, {lightProperties})
end

return Use