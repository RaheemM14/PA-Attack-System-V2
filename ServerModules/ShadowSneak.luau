-- SETTINGS
local size = Vector3.new(7,7,7) 
local color = BrickColor.new("Really black")
local transparency = 0
local reflectance = 0
local material = "Neon"
local lifetime = 2





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player)

	local damage = helperFuncs.CritDamage(40)

	-- Properties setup
	local properties1 = {
		Size = size,
		BrickColor = color,
		Transparency = transparency,
		Reflectance = reflectance,
	}

	local parts = templates.MeleeInterrupted(player, {properties1}, lifetime)
	helperFuncs.RegisterPartsHitbox(player, parts, damage)
	helperFuncs.SneakSpeedBoost(player, lifetime)

end

return Use