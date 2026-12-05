-- SETTINGS

local transparency = 0.4
local lifetime = 3
local width = 30
local height = 15

-- SCRIPT
function Use(...)
	local args = {...}
	for i = 1, 9, 1 do
		local damage = math.random(1, 10) == 1 and 20 or 10
		local size = Vector3.new(width,height,2) 
		width = width - 2
		height = height - 0.5
		local part = Instance.new("Part")
		part.Parent = game.Workspace
		part.CanCollide = false
		part.Size = size
		
		local color = BrickColor.new("Medium blue")
		local c = math.random(1,3)
		if c == 1 then
			local color = BrickColor.new("Medium blue")
		elseif c == 2 then
			local color = BrickColor.new("Steel blue")
		else
			local color = BrickColor.new("Pastel Blue")
		end
		
		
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
		wait(0.01)
	end
	width = 30
	height = 15
end

return Use