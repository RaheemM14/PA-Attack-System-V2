-- SCRIPT
function Use(...)
	local args = {...}
	local rand = math.random(1,100)
	local amount = nil
	if rand <= 33 then
		amount = 2
	elseif rand>33 and rand<=66 then
		amount = 3
	elseif rand>66 and rand<=83 then
		amount = 4
	else 
		amount = 5
	end
	for i = 1 , amount, 1 do
		local p = game.ServerStorage.Items:WaitForChild("WaterShuriken"):Clone()
		p.Parent = game.Workspace
		p.CanCollide = false
		p.CFrame = CFrame.new(args[1].Character.Torso.CFrame.p, args[3])
		
		local sparkles = Instance.new("Sparkles", p)
		sparkles.Enabled = true
		sparkles.SparkleColor = Color3.new(0,2.6,1)
		
		local light = Instance.new("PointLight", p)
		light.Enabled = true
		light.Color = Color3.new(0,2.6,1)
		
		p.Anchored = false
		
		local b = Instance.new("BodyVelocity")
		b.Parent = p
		b.maxForce = Vector3.new(math.huge, math.huge, math.huge)
		b.velocity = args[3]
		local debounce = true
		local DamageMod = require(game.ServerScriptService.Libraries.DamageService)
		DamageMod:RegisterWeaponPart(args[1], {p}, 15)
		game:GetService("Debris"):AddItem(p,7) 
		wait(0.2)
	end
end

return Use