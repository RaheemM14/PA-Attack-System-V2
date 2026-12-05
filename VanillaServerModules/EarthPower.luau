-- SETTINGS
local size = Vector3.new(17, 2, 17) 
local color = BrickColor.new("Reddish brown") 
local material = "Slate"
local transparency = 0
local lifetime = 7

-- SCRIPT
function Use(...)
	local args = {...}
	for i = 1, 1, 1 do
		local damage = math.random(1, 10) == 1 and 180 or 90
		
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
		part.CFrame = args[1].Character.Torso.CFrame * CFrame.new(Vector3.new(0, -1, -7))
		local bv = Instance.new("BodyVelocity")
		bv.Parent = part
		bv.maxForce = Vector3.new(math.huge, math.huge, math.huge)
		bv.velocity = Vector3.new(args[3].X, args[1].Character.Torso.CFrame.p, args[3].Z)
		local debounce = true
		local DamageMod = require(game.ServerScriptService.Libraries.DamageService)
		DamageMod:RegisterWeaponPart(args[1], {part}, damage)
		game:GetService("Debris"):AddItem(part, lifetime) 
		wait(0.01)
	end
end

return Use