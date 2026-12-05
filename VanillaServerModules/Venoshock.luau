-- SETTINGS
local color = BrickColor.new("Bright violet") 
local transparency = 0.3
local lifetime = 7

-- SCRIPT
function Use(...)
	local args = {...}
	for i = 1, 13, 1 do
		local size = Vector3.new(math.random(5,7),math.random(5,7),math.random(5,7)) 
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
		light.Color = Color3.new(85/255, 0, 127/255)
		light.Enabled = true
		light.Range = 1
		light.Shadows = false
		local smoke = Instance.new("Smoke", part)
		smoke.Color = Color3.new(97/255, 41/255, 116/255)
		smoke.Enabled = true
		smoke.Opacity = 0.3
		smoke.RiseVelocity = 1
		smoke.Size = 1
		local bv = Instance.new("BodyVelocity")
		bv.Parent = part
		bv.maxForce = Vector3.new(math.huge, math.huge, math.huge)
		bv.velocity = args[3]
		local bg = Instance.new("BodyGyro")
		bg.Parent = part
		bg.maxTorque = Vector3.new(math.huge, math.huge, math.huge)
		bg.cframe = CFrame.fromEulerAnglesXYZ(0, 0, 0)
		local debounce = true
		local DamageMod = require(game.ServerScriptService.Libraries.DamageService)
		DamageMod:RegisterWeaponPart(args[1], {part}, damage, function(hit)
			if hit:IsA'Player' then
				local explosion = Instance.new("Explosion", args[1].Character)
				explosion.DestroyJointRadiusPercent = 0
				explosion.BlastPressure = 0
				explosion.Position = part.Position
				game:GetService("Debris"):AddItem(explosion, 1)
			else
				local explosion = Instance.new("Explosion", args[1].Character)
				explosion.DestroyJointRadiusPercent = 0
				explosion.BlastPressure = 0
				explosion.Position = part.Position
				game:GetService("Debris"):AddItem(explosion, 1)
			end
		end)
		game:GetService("Debris"):AddItem(part, lifetime) 
		wait(0.01)
	end
end

return Use