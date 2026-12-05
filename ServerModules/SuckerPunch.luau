-- SETTINGS
local size = Vector3.new(5,5,5) 
local color = BrickColor.new("Black")
local transparency = 0.6
local reflectance = 0
local size2 = Vector3.new(6,6,6) 
local color2 = BrickColor.new("Plum")
local transparency2 = 0.9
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

	local parts = templates.MeleeInterrupted(player, {properties1}, lifetime)
	helperFuncs.GivePartLight(parts[1], {lightProperties})
	helperFuncs.RegisterPartsHitbox(player, parts, damage)
	helperFuncs.SuckerSpeedBoost(player, lifetime)

end

return Use