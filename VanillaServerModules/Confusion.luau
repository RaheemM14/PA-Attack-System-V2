-- SETTINGS
local size = Vector3.new(8,8,8) 
local color = BrickColor.new("Bright violet") 
local transparency = 0.4
local lifetime = 7

local material = "Neon"
-- SCRIPT
function Use(...)
	local args = {...}
	for i = 1, 1, 1 do
		local damage = math.random(1, 10) == 1 and 100 or 50
		
		local part = Instance.new("Part")
		part.Parent = game.Workspace
		part.CanCollide = false
		part.Size = size
		part.BrickColor = color
		part.Transparency = transparency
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
		local sparkles = Instance.new("Sparkles", part)
		sparkles.SparkleColor = Color3.new(144/255, 25/255, 1)
		sparkles.Enabled = true
		local light = Instance.new("PointLight", part)
		light.Brightness = 5
		light.Color = Color3.new(85/255, 0, 127/255)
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