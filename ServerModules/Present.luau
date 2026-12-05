-- SCRIPT
local initPresent = game.ServerStorage.Items:WaitForChild("Gift")
local lifetime = 30





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)


for i, child in pairs(initPresent:GetChildren()) do
	child.Anchored, child.CanCollide, child.Massless = false, false, true
	if (child:IsA("Part") or child:IsA("UnionOperation")) and child.Name~="Gift" then
		helperFuncs.WeldPartsTogether(initPresent.Gift, child, nil, true)
	end
end
initPresent.PrimaryPart = initPresent.Gift



-- SCRIPT
function Use(player, foo, velocity)
	local DamageService = require(game:GetService("ServerScriptService").Libraries.DamageService)


	local particlesProperties = { -- replacement for sparkles
		Color = ColorSequence.new(Color3.new(144/255, 25/255, 1)),
		SpreadAngle = Vector2.new(360, 360)
	}
	
	
	
	local damageRoll = math.random(1, 40)
	local dealAmount
	if damageRoll < 10 then    -- Original: 50% to deal 40, 30% to deal 80, 20% to deal 120
		dealAmount = 40
	elseif damageRoll < 20 then
		dealAmount = 80
	else
		dealAmount = 120
	end
	if damageRoll%4==0 then dealAmount*=-1 end


	local torso = player.Character.Torso
	local present = initPresent:Clone()
	present:PivotTo(CFrame.lookAt(torso.Position, torso.Position+velocity))
	
	
	helperFuncs.GivePartParticles(present.Gift, {particlesProperties})
	helperFuncs.GivePartVelocity(present.Gift, velocity)
	helperFuncs.AddToDebris({present}, lifetime)
	helperFuncs.RegisterPartsHitbox(player, present:GetChildren(), dealAmount)
	present.Parent = workspace

end

return Use