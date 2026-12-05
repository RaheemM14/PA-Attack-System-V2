-- SETTINGS
local size = Vector3.new(6,6,6) 
local color = BrickColor.new("Hot pink") 
local transparency = 0.4
local material = "Neon"
local lifetime = 7

-- SCRIPT
function Use(...)
	local args = {...}
	for i = 1, 1, 1 do
		local heal = math.random(1, 10) == 1 and 100 or 50
		local part = Instance.new("Part")
		part.Parent = game.Workspace
		part.CanCollide = false
		part.Size = size
		part.Material = material
		part.BrickColor = color
		part.Transparency = transparency
		part.TopSurface = "Smooth"
		part.BottomSurface = "Smooth"
		part.Shape = "Block"
		part.CFrame = args[1].Character.Torso.CFrame * CFrame.new(Vector3.new(0, 0, -7))
		local light = Instance.new("PointLight", part)
		light.Brightness = 5
		light.Color = Color3.new(1, 85/255, 127/255)
		light.Enabled = true
		light.Range = 5
		light.Shadows = false
		local sparkles = Instance.new("Sparkles", part)
		sparkles.Enabled = true
		sparkles.SparkleColor = Color3.new(1,1,1)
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
		DamageMod:RegisterHealPart(args[1], {part}, heal)
		game:GetService("Debris"):AddItem(part, lifetime) 
		wait(0.01)
	end
end

return Use