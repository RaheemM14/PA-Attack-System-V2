-- SETTINGS
local size = Vector3.new(6,6,6) 
local color = BrickColor.new("Pink")
local transparency = 0.4
local reflectance = 0
local size2 = Vector3.new(7,7,7) 
local color2 = BrickColor.new("Pink")
local transparency2 = 0.7
local reflectance2 = 0
local lifetime = 2





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player)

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
	local particleProperties = {
		Color = ColorSequence.new(Color3.new(247/255, 134/255, 1), Color3.new(1,1,1)),
		LightEmission = 0.5,
		LightInfluence = 0.5,
		Rate = 10,
		Lifetime = NumberRange.new(2,3),
		Speed = NumberRange.new(15,20),
		EmissionDirection = "Top",
		Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0)}),
		Texture = "http://www.roblox.com/asset/?id=587980890",
		Transparency = NumberSequence.new(0.1),
		SpreadAngle = Vector2.new(-90, 90),
		ZOffset = 0
	}
	
	
	local onHit = function(hit)
		helperFuncs.StunTarget(hit, 5, true)
	end

	templates.NormalSpeedMelee(player, {properties1, properties2}, lifetime, 0, onHit, {lightProperties}, {particleProperties})

end

return Use