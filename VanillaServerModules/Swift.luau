-- SCRIPT
function Use(...)
	local args = {...}
	local amount = 20
	local damage = math.random(1, 10) == 1 and 6 or 3
	for i = 1 , amount, 1 do
		local p = game.ServerStorage.Items:WaitForChild("Swift"):Clone()
		p.Parent = game.Workspace
		p.CanCollide = false
		--p.CFrame = CFrame.new(args[1].Character.Torso.CFrame.p, args[3])
		p.CFrame = args[1].Character.Torso.CFrame * CFrame.new(Vector3.new(math.random(-5,5), math.random(-5,5), -7))
		
		p.Anchored = false
		
		local b = Instance.new("BodyVelocity")
		b.Parent = p
		b.maxForce = Vector3.new(math.huge, math.huge, math.huge)
		b.velocity = args[3]
		local debounce = true
		local DamageMod = require(game.ServerScriptService.Libraries.DamageService)
		DamageMod:RegisterWeaponPart(args[1], {p}, damage)
		game:GetService("Debris"):AddItem(p,7) 
		wait()
	end
end

return Use