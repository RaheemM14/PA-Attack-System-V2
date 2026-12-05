-- SETTINGS
local size = Vector3.new(1,7,7) 
local color = BrickColor.new("Light blue") 
local transparency = 0.7
local lifetime = 7
local material = "Plastic"
-- SCRIPT
function Use(...)
	local args = {...}
	for i = 1, 15, 1 do
		local damage = math.random(1, 10) <= 3 and 10 or 5
		
		local part = Instance.new("Part")
		part.Parent = game.Workspace
		part.CanCollide = false
		part.Size = size
		part.BrickColor = color
		part.Transparency = transparency
		part.Material = material
		part.TopSurface = "Smooth"
		part.BottomSurface = "Smooth"
		part.Shape = "Block"
		part.CFrame = args[1].Character.Torso.CFrame * CFrame.new(Vector3.new(math.random(-3, 3), math.random(-3, 3), -7))
		local bv = Instance.new("BodyVelocity")
		bv.Parent = part
		bv.maxForce = Vector3.new(math.huge, math.huge, math.huge)
		bv.velocity = args[3]
		--local bg = Instance.new("BodyGyro")
		--bg.Parent = part
		--bg.maxTorque = Vector3.new(math.huge, math.huge, math.huge)
		--bg.cframe = CFrame.fromEulerAnglesXYZ(0, 0, 0)
		local debounce = true
		local DamageMod = require(game.ServerScriptService.Libraries.DamageService)
		DamageMod:RegisterWeaponPart(args[1], {part}, damage)
		game:GetService("Debris"):AddItem(part, lifetime) 
		wait(0.05)
	end
end

return Use