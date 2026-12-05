-- SETTINGS
local size = Vector3.new(5,5,5) 
local color = BrickColor.new("Bright violet")
local transparency = 0.7
local reflectance = 0
local material = "Neon"
local size2 = Vector3.new(3,3,3) 
local color2 = BrickColor.new("Really black")
local transparency2 = 0.3
local reflectance2 = 0
local material2 = "Neon"
local lifetime = 7

-- SCRIPT
function Use(...)
	local args = {...}
	local damage = math.random(1, 10) == 1 and 80 or 40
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
	light.Brightness = 7
	light.Color = Color3.new(37/255, 0, 56/255)
	light.Range = 10
	light.Enabled = true
	light.Shadows = false
	local fire = Instance.new("Fire", part)
	fire.Color = Color3.new(85/255, 0, 127/255)
	fire.Enabled = true
	fire.Heat = 9
	fire.SecondaryColor = Color3.new(170/255, 0, 1)
	fire.Size = 5
	local debounce = true
	local DamageMod = require(game.ServerScriptService.Libraries.DamageService)
		DamageMod:RegisterWeaponPart(args[1], {part}, damage)
	game:GetService("Debris"):AddItem(part, lifetime) 
end

return Use