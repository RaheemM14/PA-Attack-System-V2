-- SCRIPT
function Use(...)
	local args = {...}
	for i = 1 , 1 do
		local p = game.ServerStorage.Items:WaitForChild("Gift"):Clone()
		p.Parent = game.Workspace
		for _, i in pairs(p:GetChildren()) do
			i.CanCollide = false
		end
		
		local sparkles = Instance.new("Sparkles", p.Gift)
		sparkles.Enabled = true
		sparkles.SparkleColor = Color3.new(1,1,1)
		
		p:SetPrimaryPartCFrame(CFrame.new(args[1].Character.Torso.CFrame.p, args[3])) -- FIXED
		for _, i in pairs(p:GetChildren()) do
			if i:IsA'Part' or i:IsA'UnionOperation' then
				if i.Name ~= "Gift" then
					i.Parent = p.Gift
					local w1 = Instance.new("Weld", p.Gift)
					w1.Part0 = p.Gift
					w1.Part1 = i
					w1.C0 = p.Gift.CFrame:inverse()
					w1.C1 = i.CFrame:inverse()
				end	
			end
		end
		p.Gift.Anchored = false
		for _, i in pairs(p.Gift:GetChildren()) do
			if i:IsA'Part' or i:IsA'UnionOperation' then
				i.Anchored = false
			end
		end
		local b = Instance.new("BodyVelocity")
		b.Parent = p.Gift
		b.maxForce = Vector3.new(math.huge, math.huge, math.huge)
		b.velocity = args[3]
		local debounce = true
		local dmg = 0
		local rand = math.random(1, 10)
		if rand < 5 then
			dmg = 40
		elseif rand < 8 then
			dmg = 80
		else
			dmg = 120
		end
		local DamageMod = require(game.ServerScriptService.Libraries.DamageService)
		if math.random(1, 4) == 1 then
			DamageMod:RegisterHealPart(args[1], {p.Gift}, dmg)
		else
			DamageMod:RegisterWeaponPart(args[1], {p.Gift}, dmg)
		end
		game:GetService("Debris"):AddItem(p,7) 
		wait(0.01)
	end
end

return Use