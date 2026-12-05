-- SETTINGS
local size = Vector3.new(2,1,4)
local color = BrickColor.new("New Yeller") 
local transparency = 0
local reflectance = 0.1
local lifetime = 7

-- SCRIPT
function Use(...)
	local args = {...}
	for i = 1, 8, 1 do
		local damage = math.random(1, 10) == 1 and 10 or 5
		local part = Instance.new("Part")
		part.Parent = game.Workspace
		part.CanCollide = false
		part.Size = size
		part.BrickColor = color
		part.Transparency = transparency
		part.TopSurface = "Smooth"
		part.BottomSurface = "Smooth"
		part.Reflectance = reflectance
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
		wait(0.08)
	end
end

return Use