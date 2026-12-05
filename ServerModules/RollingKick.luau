-- SETTINGS
local size = Vector3.new(6,6,6) 
local color = BrickColor.new("Bright red")
local transparency = 0.2
local reflectance = 0
local size2 = Vector3.new(7,7,7) 
local color2 = BrickColor.new("Khaki")
local transparency2 = 0.8
local reflectance2 = 0
local material = "Neon"
local lifetime = 3





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player)

	local damage = helperFuncs.CritDamage(60)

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


	local onHit = function(hit)
		if math.random(1,3)==1 then helperFuncs.StunTarget(hit, 5, true) end
	end

	templates.NormalSpeedMelee(player, {properties1, properties2}, lifetime, damage, onHit)

end

return Use