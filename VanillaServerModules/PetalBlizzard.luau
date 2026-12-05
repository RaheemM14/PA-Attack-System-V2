-- SETTINGS

local transparency = 0.3
local lifetime = 7

-- SCRIPT
function Use(...)
	local args = {...}
	for i = 1, 18, 1 do
		local damage = math.random(1, 10) == 1 and 10 or 5
		local size = Vector3.new(math.random(9,11),math.random(9,11),math.random(9,11)) 
		local part = Instance.new("Part")
		local color =  math.random(1, 2) == 1 and BrickColor.new("Carnation pink") or BrickColor.new("Bright green")  
		part.Parent = game.Workspace
		part.CanCollide = false
		part.Size = size
		part.BrickColor = color
		part.Transparency = transparency
		part.TopSurface = "Smooth"
		part.BottomSurface = "Smooth"
		part.Shape = "Block"
		part.CFrame = args[1].Character.Torso.CFrame * CFrame.new(Vector3.new(math.random(-5,5), math.random(-5,5), -7))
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