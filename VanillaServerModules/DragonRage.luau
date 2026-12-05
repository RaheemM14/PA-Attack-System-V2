-- SETTINGS

local color = BrickColor.new("Bright violet") 
local transparency = 0.7
local material = "Neon"

local color2 = BrickColor.new("Bright yellow")
local transparency2 = 0.3
local material2 = "Neon"
local lifetime = 7

-- SCRIPT
function Use(...)
	local args = {...}
	for i = 1, 4, 1 do
		local size = Vector3.new(math.random(5,6),math.random(5,6),math.random(5,6)) 
		local damage = math.random(1, 10) == 1 and 10 or 5
		local size2 = Vector3.new(math.random(3, 4), math.random(3, 4), math.random(3, 4))
		local part = Instance.new("Part")
		part.Parent = game.Workspace
		part.CanCollide = false
		part.Size = size
		part.BrickColor = color
		part.Transparency = transparency
		part.TopSurface = "Smooth"
		part.BottomSurface = "Smooth"
		part.Shape = "Block"
		part.Material = material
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
		local debounce = true
		local DamageMod = require(game.ServerScriptService.Libraries.DamageService)
		DamageMod:RegisterWeaponPart(args[1], {part}, damage)
		local light = Instance.new("PointLight", part)
		light.Brightness = 2
		light.Color = Color3.new(85/255, 0, 127/255)
		light.Enabled = true
		light.Range = 10
		light.Shadows = false
		game:GetService("Debris"):AddItem(part, lifetime)
		wait(0.01)
	end
end

return Use