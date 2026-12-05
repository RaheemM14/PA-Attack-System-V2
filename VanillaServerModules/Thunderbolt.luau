-- SETTINGS
local size = Vector3.new(math.random(6,9),math.random(6,9),math.random(6,9)) 
local color = BrickColor.new("Gold") 
local transparency = 0.4
local material = "Neon"
local reflectance = 0.3
local lifetime = 7

-- SCRIPT
function Use(...)
	local args = {...}
	for i = 1, 9, 1 do
		local damage = math.random(1, 10) == 1 and 20 or 10
		local part = Instance.new("Part")
		part.Parent = game.Workspace
		part.Reflectance = reflectance
		part.Transparency = transparency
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
		light.Brightness = 13
		light.Color = Color3.new(1,1,0)
		light.Enabled = true
		light.Range = 13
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
		wait(0.01)
	end
end

return Use