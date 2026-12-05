-- SETTINGS

local color = BrickColor.new("Black") 
local transparency = 0.5

local color2 = BrickColor.new("Really red")
local material2 = "Neon"
local transparency2 = 0.5
local lifetime = 7

-- SCRIPT
function Use(...)
	local args = {...}
	for i = 1, 8, 1 do
		local size = Vector3.new(math.random(5,7),math.random(5,7),math.random(5,7)) 
		local size2 = Vector3.new(math.random(3,5),math.random(3,5),math.random(3,5))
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
		part.Material = material2
		part.TopSurface = "Smooth"
		part.BottomSurface = "Smooth"
		part.Shape = "Block"
		part.CFrame = args[1].Character.Torso.CFrame * CFrame.new(Vector3.new(0, 0, -7))
		local light = Instance.new("PointLight", part)
		light.Color = Color3.new(1,0,0)
		light.Brightness = 2
		light.Enabled = true
		light.Range = 10
		light.Shadows = false
		local smoke = Instance.new("Smoke", part)
		smoke.Color = Color3.new(0,0,0)
		smoke.Enabled = true
		smoke.Opacity = 1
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
		DamageMod:RegisterWeaponPart(args[1], {part}, damage)
		game:GetService("Debris"):AddItem(part, lifetime) 
		wait(0.01)
	end
end

return Use