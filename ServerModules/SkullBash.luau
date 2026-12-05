local stunSize = Vector3.new(10, 10, 10)
local stunColor = BrickColor.new("Medium stone grey")
local stunTransparency = 0
local stunReflectance = 0.3
local stunMaterial = "SmoothPlastic"

local size = Vector3.new(6,6,6) 
local color = BrickColor.new("Medium stone grey")
local transparency = 0.4
local reflectance = 0
local size2 = Vector3.new(7,7,7) 
local color2 = BrickColor.new("Mid gray")
local transparency2 = 0.7
local reflectance2 = 0
local material = "SmoothPlastic"
local lifetime = 3





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player)
	
	local damage = helperFuncs.CritDamage(130)
	local stunTime = 1.5
	local effect = function() helperFuncs.ChangeMaxHealth(player, 10) end

	-- Properties setup
	local stunProperties = {
		BrickColor = stunColor,
		Transparency = stunTransparency,
		Reflectance = stunReflectance,
		Material = stunMaterial
	}
	local lightProperties = {
		Brightness = 1,
		Color = Color3.new(85/255, 1, 1),
		Range = 5
	}
	
	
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

	templates.SelfStun(player, stunProperties, size, stunTime, effect, {lightProperties})
	
	task.wait(0.1)
	
	templates.NormalSpeedMelee(player, {properties1, properties2}, lifetime, damage)

end

return Use