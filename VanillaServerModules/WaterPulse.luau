-- SETTINGS
local size = Vector3.new(6,6,6) 
local color = BrickColor.new("Bright blue")
local transparency = 0.8
local reflectance = 0.6
local material = "Neon"
local size2 = Vector3.new(5,5,5) 
local color2 = BrickColor.new("Bright blue")
local transparency2 = 0.8
local reflectance2 = 0
local material2 = "Neon"
local lifetime = 7

-- SCRIPT
function Use(...)
	local damage = math.random(1, 10) == 1 and 60 or 30
	local args = {...}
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
	light.Brightness = 2
	light.Color = Color3.new(85/255, 1, 1)
	light.Range = 8
	light.Enabled = true
	light.Shadows = false
	local smoke = Instance.new("Smoke", part)
	smoke.Color = Color3.new(14/255, 17/255, 62/255)
	smoke.Enabled = true
	smoke.Opacity = 1
	smoke.RiseVelocity = 1
	smoke.Size = 1
	local sparkles = Instance.new("Sparkles", part)
	sparkles.Enabled = true
	sparkles.SparkleColor = Color3.new(0, 85/255, 1)
	local debounce = true
	local DamageMod = require(game.ServerScriptService.Libraries.DamageService)
		DamageMod:RegisterWeaponPart(args[1], {part}, damage)
	game:GetService("Debris"):AddItem(part, lifetime) 
end

return Use