-- SETTINGS
local size = Vector3.new(6,6,6) 
local color = BrickColor.new("Khaki")
local transparency = 0.3
local size2 = Vector3.new(6,6,6) 
local color2 = BrickColor.new("Khaki")
local transparency2 = 0.3
local lifetime = 1

-- SCRIPT
function Use(...)
	local damage = math.random(1, 10) == 1 and 70 or 35
	local args = {...}
	local part = Instance.new("Part")
	part.Parent = game.Workspace
	part.CanCollide = false
	part.Size = size
	part.BrickColor = color
	part.Transparency = transparency
	part.TopSurface = "Smooth"
	part.BottomSurface = "Smooth"
	part.Shape = "Block"
	part.CFrame = args[1].Character.Torso.CFrame * CFrame.new(Vector3.new(-4, 0, 15))
	local bv = Instance.new("BodyVelocity")
	bv.Parent = part
	bv.maxForce = Vector3.new(math.huge, math.huge, math.huge)
	bv.velocity = Vector3.new(args[3].X, args[1].Character.Torso.CFrame.p, args[3].Z)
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
	part.TopSurface = "Smooth"
	part.BottomSurface = "Smooth"
	part.Shape = "Block"
	part.CFrame = args[1].Character.Torso.CFrame * CFrame.new(Vector3.new(4, 0, 15))
	local bv = Instance.new("BodyVelocity")
	bv.Parent = part
	bv.maxForce = Vector3.new(math.huge, math.huge, math.huge)
	bv.velocity = Vector3.new(args[3].X, args[1].Character.Torso.CFrame.p, args[3].Z)
	local bg = Instance.new("BodyGyro")
	bg.Parent = part
	bg.maxTorque = Vector3.new(math.huge, math.huge, math.huge)
	bg.cframe = CFrame.fromEulerAnglesXYZ(0, 0, 0)
	local debounce = true
	local DamageMod = require(game.ServerScriptService.Libraries.DamageService)
		DamageMod:RegisterWeaponPart(args[1], {part}, damage)
	game:GetService("Debris"):AddItem(part, lifetime) 
end

return Use