-- SETTINGS
local size = Vector3.new(12,12,12) 
local color = BrickColor.new("Daisy orange")
local transparency = 0.8
local reflectance = 0
local material = "Neon"
local size2 = Vector3.new(10,10,10) 
local color2 = BrickColor.new("Gold")
local transparency2 = 0.4
local reflectance2 = 0
local material2 = "Neon"
local lifetime = 7

-- SCRIPT
function Use(...)
	local args = {...}
	local damage = math.random(1, 10) == 1 and 140 or 70
	local part = Instance.new("Part")
	part.Parent = game.Workspace
	part.CanCollide = false
	part.Size = size
	part.BrickColor = color
	part.Transparency = transparency
	part.Reflectance = reflectance
	part.TopSurface = "Smooth"
	part.Material = material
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
		DamageMod:RegisterWeaponPart(args[1], {part}, damage)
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
	part.Material = material2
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
	light.Brightness = 5
	light.Color = Color3.new(37/255, 0, 56/255)
	light.Range = 10
	light.Enabled = true
	light.Shadows = false
	local Particle = Instance.new("ParticleEmitter", part)
	Particle.Color = ColorSequence.new(Color3.new(1, 105/255, 19/255), Color3.new(1,1,127/255))
	Particle.LightEmission = 0.1
	Particle.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0)})
	Particle.Texture = "http://www.roblox.com/asset/?id=242102147"
	Particle.Transparency = NumberSequence.new(0.2)
	Particle.ZOffset = 0 
	local debounce = true
	local DamageMod = require(game.ServerScriptService.Libraries.DamageService)
		DamageMod:RegisterWeaponPart(args[1], {part}, damage)
	game:GetService("Debris"):AddItem(part, lifetime) 
end

return Use