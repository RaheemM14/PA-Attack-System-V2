-- SETTINGS

local material = "Neon"
local transparency = 0.4
local reflectance = 0.4
local lifetime = 7
local maxSize = 13

-- SCRIPT
function Use(...)
	local args = {...}
	for i = 1, 10, 1 do
		local damage = math.random(1, 10) == 1 and 30 or 15
		local size = Vector3.new(maxSize, maxSize, maxSize) 
		maxSize = maxSize - 1
		local part = Instance.new("Part")
		part.Parent = game.Workspace
		part.CanCollide = false
		part.Size = size
		part.BrickColor = BrickColor.Random()
		part.Transparency = transparency
		part.TopSurface = "Smooth"
		part.Material = material
		part.Reflectance = reflectance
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
		local light = Instance.new("PointLight", part)
		light.Brightness = 10
		light.Color = Color3.new(1,1,1)
		light.Enabled = true
		light.Range = 10
		light.Shadows = false
		local debounce = true
		local DamageMod = require(game.ServerScriptService.Libraries.DamageService)
		DamageMod:RegisterWeaponPart(args[1], {part}, damage)
		game:GetService("Debris"):AddItem(part, lifetime) 
		wait(0.025)
	end
	if game.Workspace ~= nil then
					if args[1].Character:FindFirstChild("Torso") then
						args[1].Character.Torso.Anchored = true
					end
				end
				wait(3)
				if game.Workspace ~= nil then
					if args[1].Character:FindFirstChild("Torso") then
						args[1].Character.Torso.Anchored = false
					end
				end
	maxSize = 13
end



return Use