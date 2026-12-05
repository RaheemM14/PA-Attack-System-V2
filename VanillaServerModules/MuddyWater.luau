-- SETTINGS

local color = BrickColor.new("Pine Cone") 
local transparency = 0.3
local lifetime = 0.8

-- SCRIPT
function Use(...)
	local args = {...}
	for i = 1, 11, 1 do
		local damage = math.random(1, 9) == 1 and 20 or 10
		local size = Vector3.new(math.random(18,20),math.random(12,14),2) 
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
		local debounce = true
		local DamageMod = require(game.ServerScriptService.Libraries.DamageService)
		DamageMod:RegisterWeaponPart(args[1], {part}, damage)
		game:GetService("Debris"):AddItem(part, lifetime) 
		wait(0.02)
	end
end

return Use