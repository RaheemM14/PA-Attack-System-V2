-- SCRIPT
local initShuriken = game.ServerStorage.Items:WaitForChild("WaterShuriken")
local lifetime = 30





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player, foo, velocity)
	
	local Stats = require(game.ServerScriptService.Stats)
	local ashGren = Stats.GetStat(player, "Current_Pokemon") == "Ash-Greninja"
	
	
	
	local lightProperties = {
		Brightness = 1,
		Color = Color3.new(0,2.6,1),
		Range = 1
	}
	local particlesProperties = { -- replacement for sparkles
		Color = ColorSequence.new(Color3.new(0,2.6,1)),
		SpreadAngle = Vector2.new(360, 360)
	}
	
	
	local hits
	local baseDamage

	if ashGren then
		hits = 3
		baseDamage = 25
	else
		baseDamage = 15
		local roll = math.random()
		if roll < 1/3 then
			hits = 2
		elseif roll < 2/3 then
			hits = 3
		elseif roll < 5/6 then
			hits = 4
		else
			hits = 5
		end
	end

	local bodyOfLoop = function(i)
		local damage = helperFuncs.CritDamage(baseDamage)

		local shuriken = initShuriken:Clone()
		shuriken.Anchored, shuriken.CanCollide, shuriken.Massless = false, false, true
		shuriken.CFrame = player.Character.Torso.CFrame * CFrame.new(0, 0, -7)
		if ashGren then shuriken.Size *= 2 end
		
		helperFuncs.GivePartLight(shuriken, {lightProperties})
		helperFuncs.GivePartParticles(shuriken, {particlesProperties})
		helperFuncs.GivePartVelocity(shuriken, velocity)
		helperFuncs.AddToDebris({shuriken}, lifetime)
		helperFuncs.RegisterPartsHitbox(player, {shuriken}, damage)
		shuriken.Parent = workspace
	end
	helperFuncs.LoopAttack(bodyOfLoop, hits)

end

return Use