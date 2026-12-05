-- SCRIPT
local initSwift = game.ServerStorage.Items:WaitForChild("Swift")
local lifetime = 30





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player, foo, velocity)


	local bodyOfLoop = function(i)
		local damage = helperFuncs.CritDamage(3, 4)
		
		local swift = initSwift:Clone()
		swift.Anchored, swift.CanCollide, swift.Massless = false, false, true
		swift.CFrame = player.Character.Torso.CFrame * CFrame.new(math.random(-5,5), math.random(-5,5), -7)

		helperFuncs.GivePartVelocity(swift, velocity)
		helperFuncs.AddToDebris({swift}, lifetime)
		helperFuncs.RegisterPartsHitbox(player, {swift}, damage)
		swift.Parent = workspace
	end
	helperFuncs.LoopAttack(bodyOfLoop, 20)

end

return Use