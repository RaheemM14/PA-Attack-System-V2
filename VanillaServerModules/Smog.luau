-- SETTINGS
local size = Vector3.new(math.random(7,10),math.random(7,10),math.random(7,10)) 
local color = BrickColor.new("Black") 
local transparency = 0.2
local material = "Plastic"
local lifetime = 7

-- SCRIPT
function Use(...)
	local args = {...}
	for i = 1, 6, 1 do
		local damage = math.random(1, 10) == 1 and 10 or 5
		local part = Instance.new("Part")
		part.Parent = game.Workspace
		part.Material = material
		part.CanCollide = false
		part.Size = size
		part.BrickColor = color
		part.Transparency = transparency
		part.TopSurface = "Smooth"
		part.BottomSurface = "Smooth"
		part.Shape = "Block"
		part.CFrame = args[1].Character.Torso.CFrame * CFrame.new(Vector3.new(0, 0, -7))
		local light = Instance.new("PointLight", part)
		light.Brightness = 2
		light.Color = Color3.new(26/255, 0, 39/255)
		light.Enabled = true
		light.Range = 2
		light.Shadows = false
		local smoke = Instance.new("Smoke", part)
		smoke.Color = Color3.new(0,0,0)
		smoke.Enabled = true
		smoke.Opacity = 0.4
		smoke.RiseVelocity = 1
		smoke.Size = 3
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