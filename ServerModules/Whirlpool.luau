-- SCRIPT
local initWhirlpool = game.ServerStorage.Items:WaitForChild("Whirlpool")
local lifetime = 30





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player, foo, velocity)


	local lightProperties = {
		Brightness = 1,
		Color = Color3.new(148/255, 1/255, 161/255),
		Range = 10
	}
	local particlesProperties = { -- replacement for smoke
		Texture = "rbxassetid://254959503",
		Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.1, 0.3), NumberSequenceKeypoint.new(1, 1)}),
		Size = NumberSequence.new(10),
		Rate = 5,
		Speed = NumberRange.new(1),
		Color = ColorSequence.new(Color3.fromRGB(4, 175, 236))
	}



	local damage = helperFuncs.CritDamage(35, 0)
	local damagePerTick = 15
	local ticks = 5
	local timeBetweenTicks = 5
	local onHit = function(hit)
		helperFuncs.DamageOverTime(player, hit, damagePerTick, ticks, timeBetweenTicks, {particlesProperties})
	end
	

	local whirlpool = initWhirlpool:Clone()
	whirlpool.Anchored, whirlpool.CanCollide, whirlpool.Massless = false, false, true
	whirlpool.CFrame = player.Character.Torso.CFrame * CFrame.new(0, 0, -7)


	helperFuncs.GivePartLight(whirlpool, {lightProperties})
	helperFuncs.GivePartVelocity(whirlpool, velocity)
	helperFuncs.AddToDebris({whirlpool}, lifetime)
	helperFuncs.RegisterPartsHitbox(player, {whirlpool}, damage, onHit)
	whirlpool.Parent = workspace

end

return Use