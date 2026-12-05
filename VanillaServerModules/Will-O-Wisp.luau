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
		
		local part = Instance.new("Part")
		part.Parent = game.Workspace
		part.CanCollide = false
		part.Size = size
		part.BrickColor = color
		part.Transparency = transparency
		part.TopSurface = "Smooth"
		part.BottomSurface = "Smooth"
		part.Shape = "Block"
		part.CFrame = args[1].Character.Torso.CFrame * CFrame.new(Vector3.new(0, 0, -7))
		local light = Instance.new("PointLight", part)
		light.Brightness = 1
		light.Color = Color3.new(148/255, 1/255, 161/255)
		light.Range = 10
		light.Enabled = true
		light.Shadows = false
		local PEffect = Instance.new("Fire", part)
		PEffect.Color = Color3.new(123/255, 47/255, 123/255)
		PEffect.Heat = 9
		PEffect.SecondaryColor = Color3.new(67/255, 25/255, 67/255)
		PEffect.Size = 7.5
		local bv = Instance.new("BodyVelocity")
		bv.Parent = part
		bv.maxForce = Vector3.new(math.huge, math.huge, math.huge)
		bv.velocity = args[3]
		local bg = Instance.new("BodyGyro")
		bg.Parent = part
		bg.maxTorque = Vector3.new(math.huge, math.huge, math.huge)
		bg.cframe = CFrame.fromEulerAnglesXYZ(0, 0, 0)
		local debounce = true
		game:GetService("Debris"):AddItem(part, lifetime) 
		table.insert(parts, part)
		wait(0.01)
	end
	local DamageMod = require(game.ServerScriptService.Libraries.DamageService)
	DamageMod:RegisterWeaponPart(args[1], parts, 0, function(hit) 
		local Humanoid
		local Effect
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
		if Humanoid and Humanoid.Parent ~= nil then
			if Humanoid.Parent:FindFirstChild("Torso") then
				Effect = Instance.new("Fire", Humanoid.Parent.Torso)
				Effect.Color = Color3.new(123/255, 47/255, 123/255)
				Effect.Heat = 9
				Effect.SecondaryColor = Color3.new(67/255, 25/255, 67/255)
				Effect.Size = 7.5
			end
			for i = 1, 5, 1 do
				DamageMod:RegisterDamage(args[1], hit, 15)
				wait(5)
			end
			if Effect ~= nil and Effect.Parent ~= nil then
				Effect:Destroy()
			end
		end
	end)
end

return Use