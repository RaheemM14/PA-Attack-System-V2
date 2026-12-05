-- SCRIPT
local initCurse = game.ServerStorage.Items:WaitForChild("Curse")
local lifetime = 30

local selfRecoil = 0.25 -- multiplied by the user's max hp (this is 0.5 in vanilla)
local damageOnPlayers = 0.2 -- multiplied by user's max hp
local damageOnBosses = 200





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player, foo, velocity)
	
	
	local particlesProperties = { -- replacement for smoke
		Texture = "rbxassetid://254959503",
		Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.1, 0.3), NumberSequenceKeypoint.new(1, 1)}),
		Size = NumberSequence.new(10),
		Rate = 5,
		Speed = NumberRange.new(1),
		Color = ColorSequence.new(Color3.new(107/255, 50/255, 124/255))
	}
	
	

	local character = player.Character
	local health = character.Humanoid.MaxHealth
	local torso = character.Torso

	local curse = initCurse:Clone()
	curse.Anchored, curse.CanCollide, curse.Massless = false, false, true
	curse.CFrame = CFrame.lookAt(torso.Position, torso.Position+velocity)

	helperFuncs.GivePartVelocity(curse, velocity)
	helperFuncs.AddToDebris({curse}, lifetime)
	

	local ticks = 5
	local timeBetweenTicks = 5
	local onHit = function(hit)
		local damagePerTick
		if hit:IsA("Player") then damagePerTick = damageOnPlayers*health else damagePerTick = damageOnBosses end
		helperFuncs.DamageOverTime(player, hit, damagePerTick, ticks, timeBetweenTicks, {particlesProperties})
	end
	
	
	helperFuncs.RegisterPartsHitbox(player, {curse}, 0, onHit)
	curse.Parent = workspace

	helperFuncs.ChangeCurrentHealth(player, math.floor(-selfRecoil*health))

end

return Use