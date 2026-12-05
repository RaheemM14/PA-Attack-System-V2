-- SETTINGS
local size = Vector3.new(6,6,6) 
local color = BrickColor.new("Cyan")
local transparency = 0.2
local reflectance = 0
local size2 = Vector3.new(7,7,7) 
local color2 = BrickColor.new("Electric blue")
local transparency2 = 0.8
local reflectance2 = 0
local material = "Neon"
local lifetime = 3





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player)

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
		Material = material
	}
	local lightProperties = {
		Brightness = 1,
		Color = Color3.new(85/255, 1, 1),
		Range = 5
	}
	
	
	local onHit = function(hit)
		if math.random(1,5)==1 then helperFuncs.StunTarget(hit, 5, true) end
	end

	templates.NormalSpeedMelee(player, {properties1, properties2}, lifetime, damage, onHit, {lightProperties})

end

return Use