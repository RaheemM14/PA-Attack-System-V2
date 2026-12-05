-- SETTINGS
 
local color = BrickColor.new("Dark blue") 
local material = "Neon"
local transparency = 0
local lifetime = 7

-- SCRIPT
function Use(...)
	local args = {...}
	for i = 1, 11, 1 do
		local size = Vector3.new(math.random(6,7),math.random(6,7),math.random(6,7))
		local damage = math.random(1, 10) == 1 and 20 or 10
		local part = Instance.new("Part")
		part.Parent = game.Workspace
		part.CanCollide = false
		part.Size = size
		part.BrickColor = color
		part.Material = material
		part.Transparency = transparency
		part.TopSurface = "Smooth"
		part.BottomSurface = "Smooth"
		part.Shape = "Block"
		part.CFrame = args[1].Character.Torso.CFrame * CFrame.new(Vector3.new(math.random(-7,7), math.random(-7,7), -7))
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
		light.Color = Color3.new(255/255, 13/255, 255/255)
		light.Range = 5
		light.Enabled = true
		light.Shadows = false
		local debounce = true
		local DamageMod = require(game.ServerScriptService.Libraries.DamageService)
		DamageMod:RegisterWeaponPart(args[1], {part}, damage)
		game:GetService("Debris"):AddItem(part, lifetime) 
		wait(0.01)
	end
end

return Use