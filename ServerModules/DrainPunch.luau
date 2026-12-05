-- SETTINGS
local size = Vector3.new(10,10,10) 
local color = BrickColor.new("Bright green")
local transparency = 0.4
local reflectance = 0
local size2 = Vector3.new(9,9,9) 
local color2 = BrickColor.new("Crimson")
local transparency2 = 0.7
local reflectance2 = 0
local lifetime = 2





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player)

	local damage = helperFuncs.CritDamage(75)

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
	
	local onHit = function(hit) 
		if player.Character:FindFirstChild("Humanoid") then
			player.Character.Humanoid.Health += 35
		end
	end

	templates.NormalSpeedMelee(player, {properties1, properties2}, lifetime, damage, onHit, {lightProperties})

end

return Use