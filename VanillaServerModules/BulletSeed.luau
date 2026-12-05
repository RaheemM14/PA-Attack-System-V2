-- SETTINGS
local size = Vector3.new(3,3,3) 
local color = BrickColor.new("Pine Cone") 
local transparency = 0
local lifetime = 7

-- SCRIPT
function Use(...)
	local args = {...}
	local damage = math.random(1, 10) == 1 and 50 or 25
	
	local num = math.random(1, 100)
	local beb = nil
	if num <= 38 then beb = 2
	elseif num > 38 and num <= 75 then beb = 3
	elseif num > 75 and num <= 88 then beb = 4
	elseif num > 88 and num <= 100 then beb = 5
		
	end
	for i = 1, beb, 1 do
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
		local bg = Instance.new("BodyGyro")
		bg.Parent = part
		bg.maxTorque = Vector3.new(math.huge, math.huge, math.huge)
		bg.cframe = CFrame.fromEulerAnglesXYZ(0, 0, 0)
		local debounce = true
		local DamageMod = require(game.ServerScriptService.Libraries.DamageService)
		DamageMod:RegisterWeaponPart(args[1], {part}, damage)
		game:GetService("Debris"):AddItem(part, lifetime) 
		wait(0.05)
	end
end

return Use