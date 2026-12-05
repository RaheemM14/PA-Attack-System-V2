-- SETTINGS
local color = BrickColor.new("Plum") 
local transparency = 0.3
local lifetime = 7
-- SCRIPT
function Use(...)
	local args = {...}
	local parts = {}
	for i = 1, 1, 1 do
		-- set
		local size = Vector3.new(math.random(3,5),math.random(3,5),math.random(3,5)) 
		local damage = math.random(1, 10) == 1 and 10 or 5
		
		local part = game.ServerStorage.Items:WaitForChild("Whirlpool"):Clone()
		part.Parent = game.Workspace
		part.CFrame = args[1].Character.Torso.CFrame * CFrame.new(Vector3.new(0, 0, -7))
		local light = Instance.new("PointLight", part)
		light.Brightness = 1
		light.Color = Color3.new(148/255, 1/255, 161/255)
		light.Range = 10
		light.Enabled = true
		light.Shadows = false
		local bv = Instance.new("BodyVelocity")
		bv.Parent = part
		bv.maxForce = Vector3.new(math.huge, math.huge, math.huge)
		bv.velocity = args[3]
		local bg = Instance.new("BodyAngularVelocity")
		bg.Parent = part
		bg.AngularVelocity = Vector3.new(0, 5, 0)
		bg.maxTorque = Vector3.new(math.huge, math.huge, math.huge)
		local debounce = true
		game:GetService("Debris"):AddItem(part, lifetime) 
		table.insert(parts, part)
		wait(0.01)
	end
	local DamageMod = require(game.ServerScriptService.Libraries.DamageService)
	DamageMod:RegisterWeaponPart(args[1], parts, 35, function(hit) 
		local Humanoid
		if hit:IsA'Player' then
			if hit.Character then
				if hit.Character:FindFirstChild("Humanoid") then
					Humanoid = hit.Character.Humanoid
				end
			end
		else
			if hit:FindFirstChild("Humanoid") then
				Humanoid = hit.Humanoid
			end
		end
		local PEffect = Instance.new("Smoke", Humanoid.Parent.Torso)
		PEffect.Color = BrickColor.new("Cyan").Color
		PEffect.Opacity = 0.3
		PEffect.RiseVelocity = 0.5
		PEffect.Size = 1.5
		if Humanoid and Humanoid.Parent ~= nil then
			for i = 1, 5, 1 do
				DamageMod:RegisterDamage(args[1], hit, 15)
				wait(5)
			end
		end
		if PEffect ~= nil and PEffect.Parent ~= nil then
			PEffect:Destroy()
		end
	end)
end

return Use