-- SETTINGS
local size = Vector3.new(7,7,7) 
local color = BrickColor.new("Olive")
local transparency = 0.6
local reflectance = 0
local material = "Neon"
local size2 = Vector3.new(3,3,3) 
local color2 = BrickColor.new("Bright red")
local transparency2 = 0.2
local reflectance2 = 0
local material2 = "Neon"
local lifetime = 7

-- SCRIPT
function Use(...)
	local damage = math.random(1, 10) == 1 and 120 or 60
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
	light.Brightness = 5
	light.Color = Color3.new(1,1,0)
	light.Range = 10
	light.Enabled = true
	light.Shadows = false
	local debounce = true
	local DamageMod = require(game.ServerScriptService.Libraries.DamageService)
		DamageMod:RegisterWeaponPart(args[1], {part}, damage)
	game:GetService("Debris"):AddItem(part, lifetime) 
end

return Use