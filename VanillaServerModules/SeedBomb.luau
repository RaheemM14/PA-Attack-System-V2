-- SETTINGS
local size = Vector3.new(6,6,6) 
local color = BrickColor.new("Brown")
local transparency = 0
local reflectance = 0
local size2 = Vector3.new(8,8,8) 
local color2 = BrickColor.new("Daisy orange")
local transparency2 = 0.7
local reflectance2 = 0
local lifetime = 7

-- SCRIPT
function Use(...)
	local args = {...}
	local damage = math.random(1, 10) == 1 and 160 or 80
	local part = Instance.new("Part")
	part.Parent = game.Workspace
	part.CanCollide = false
	part.Size = size
	part.BrickColor = color
	part.Transparency = transparency
	part.Reflectance = reflectance
	part.TopSurface = "Smooth"
	part.BottomSurface = "Smooth"
	part.Shape = "Block"
	part.CFrame = args[1].Character.Torso.CFrame * CFrame.new(Vector3.new(0, 0, -7))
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
	local part = Instance.new("Part")
	part.Parent = game.Workspace
	part.CanCollide = false
	part.Size = size2
	part.BrickColor = color2
	part.Transparency = transparency2
	part.Reflectance = reflectance2
	part.TopSurface = "Smooth"
	part.BottomSurface = "Smooth"
	part.Shape = "Block"
	part.CFrame = args[1].Character.Torso.CFrame * CFrame.new(Vector3.new(0, 0, -7))
	local bv = Instance.new("BodyVelocity")
	bv.Parent = part
	bv.maxForce = Vector3.new(math.huge, math.huge, math.huge)
	bv.velocity = args[3]
	local bg = Instance.new("BodyGyro")
	bg.Parent = part
	bg.maxTorque = Vector3.new(math.huge, math.huge, math.huge)
	bg.cframe = CFrame.fromEulerAnglesXYZ(0, 0, 0)
	local light = Instance.new("PointLight", part)
	light.Brightness = 0
	light.Color = Color3.new(85/255, 0, 127/255)
	light.Range = 0
	light.Enabled = true
	light.Shadows = false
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
end

return Use