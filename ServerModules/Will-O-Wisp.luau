-- SETTINGS
local color = BrickColor.new("Plum") 
local transparency = 0.3
local material = "SmoothPlastic"
local lifetime = 7





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player, foo, velocity)

	-- Properties setup
	local properties = {
		Size = Vector3.new(math.random(3,5),math.random(3,5),math.random(3,5)),
		BrickColor = color,
		Transparency = transparency,
		Material = material,
		CFrame = player.Character.Torso.CFrame * CFrame.new(0, 0, -7)
	}
	local lightProperties = {
		Brightness = 5,
		Color = Color3.new(85/255, 0, 127/255),
		Range = 5
	}
	local particleProperties1 = {   -- replacement for fire (primary color)
		Color = ColorSequence.new(Color3.new(123/255, 47/255, 123/255)),
		LightEmission = 0.6,
		LightInfluence = 1,
		Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 1.75), NumberSequenceKeypoint.new(1, 0)}),
		Texture = "http://www.roblox.com/asset/?id=16155148898",
		Lifetime = NumberRange.new(3),
		RotSpeed = NumberRange.new(-50, 50),
		Speed = NumberRange.new(3),
		Rate = 100
	}
	local particleProperties2 = {   -- replacement for fire (secondary color)
		Color = ColorSequence.new(Color3.new(67/255, 25/255, 67/255)),
		LightEmission = 0.6,
		LightInfluence = 1,
		Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0)}),
		Texture = "http://www.roblox.com/asset/?id=16155148898",
		Lifetime = NumberRange.new(3),
		RotSpeed = NumberRange.new(-50, 50),
		Speed = NumberRange.new(3),
		Rate = 100
	}
	
	
	

	local hitParticleProperties1 = {   -- replacement for fire (primary color)
		Color = ColorSequence.new(Color3.new(123/255, 47/255, 123/255)),
		LightEmission = 0.6,
		LightInfluence = 1,
		Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 1.75), NumberSequenceKeypoint.new(1, 0)}),
		Texture = "http://www.roblox.com/asset/?id=16155148898",
		Lifetime = NumberRange.new(3),
		RotSpeed = NumberRange.new(-50, 50),
		Speed = NumberRange.new(3),
		Rate = 100
	}
	local hitParticleProperties2 = {   -- replacement for fire (secondary color)
		Color = ColorSequence.new(Color3.new(67/255, 25/255, 67/255)),
		LightEmission = 0.6,
		LightInfluence = 1,
		Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0)}),
		Texture = "http://www.roblox.com/asset/?id=16155148898",
		Lifetime = NumberRange.new(3),
		RotSpeed = NumberRange.new(-50, 50),
		Speed = NumberRange.new(3),
		Rate = 100
	}
	
	local damagePerTick = 15
	local ticks = 5
	local timeBetweenTicks = 5
	local onHit = function(hit)
		helperFuncs.DamageOverTime(player, hit, damagePerTick, ticks, timeBetweenTicks, {hitParticleProperties1, hitParticleProperties2})
	end


	templates.SingleProjectile(player, properties, velocity, lifetime, 0, onHit, {lightProperties}, {particleProperties1, particleProperties2})

end

return Use