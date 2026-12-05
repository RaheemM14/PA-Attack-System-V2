-- SETTINGS
local size = Vector3.new(8,8,8) 
local color = BrickColor.new("New Yeller")
local transparency = 0.5
local reflectance = 0
local size2 = Vector3.new(9,9,9) 
local color2 = BrickColor.new("Deep orange")
local transparency2 = 0.8
local reflectance2 = 0
local lifetime = 3





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player)

	local damage = helperFuncs.CritDamage(150)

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
		Color = Color3.new(1, 1, 0),
		Range = 5
	}
	
	helperFuncs.Explosion(player.Character.Torso.Position)

	templates.NormalSpeedMelee(player, {properties1, properties2}, lifetime, damage, nil, {lightProperties})
	
	task.wait(lifetime)
	helperFuncs.StunTarget(player, 3, false)
end

return Use