local transparency = 0.5
local material = "Neon"
local color = BrickColor.new("Deep orange")
local size = Vector3.new(30, 30, 30)





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player, foo, velocity)

	-- Properties setup
	local properties = {
		Transparency = transparency,
		Material = material,
		BrickColor = color,
		Size = size
	}
	local particleProperties1 = {   -- replacement for fire (primary color)
		Color = ColorSequence.new(Color3.new(227/255, 66/255, 52/255)),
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
	
	
	local damage = helperFuncs.CritDamage(120, 0)
	local damagePerTick = 15
	local ticks = 5
	local timeBetweenTicks = 5
	local range = 30
	local onHit = function(hit)
		helperFuncs.DamageOverTime(player, hit, damagePerTick, ticks, timeBetweenTicks, {particleProperties1, particleProperties2})
	end


	helperFuncs.Explosion(player.Character.Torso.Position)

	templates.AoEAttack(player, properties, range, damage, onHit)

end

return Use