-- SETTINGS
local color = BrickColor.new("Institutional white") 
local material = "Sand"
local transparency = 0
local lifetime = 4
-- SCRIPT
function Use(...)
	local args = {...}
	for i = 1, 12, 1 do
		-- set
		local size = Vector3.new(math.random(5,6),math.random(5,6),math.random(5,6)) 
		local damage = math.random(1, 5) == 1 and 10 or 5
		
		local part = Instance.new("Part")
		part.Parent = game.Workspace
		part.CanCollide = false
		part.Anchored = false
		part.Material = material
		part.Size = size
		part.BrickColor = color
		part.Transparency = transparency
		part.TopSurface = "Smooth"
		part.BottomSurface = "Smooth"
		part.Shape = "Block"
		part.CFrame = args[1].Character.Torso.CFrame * CFrame.new(Vector3.new(math.random(-6,6), math.random(20,25), math.random(-40,-35)))
		--local bv = Instance.new("BodyVelocity")
		--bv.Parent = part
		--bv.maxForce = Vector3.new(math.huge, math.huge, math.huge)
		--bv.velocity = Vector3.new(0, 0, 0)
		local debounce = true
		local DamageMod = require(game.ServerScriptService.Libraries.DamageService)
		DamageMod:RegisterWeaponPart(args[1], {part}, damage)
		game:GetService("Debris"):AddItem(part, lifetime) 
		wait(0.01)
	end
end

return Use