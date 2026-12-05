-- SETTINGS
local color = BrickColor.new("Shamrock") 
local transparency = 0.3
local lifetime = 7
local material = "Plastic"

-- SCRIPT
function Use(...)
	local args = {...}
	for i = 1, 13, 1 do
		local size = Vector3.new(math.random(7,9),math.random(7,9),math.random(7,9))
		local damage = math.random(1, 10) == 1 and 20 or 10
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
		part.CFrame = args[1].Character.Torso.CFrame * CFrame.new(Vector3.new(math.random(-3,3), math.random(-3,3), -7))
		local particles = Instance.new("ParticleEmitter", part)
		particles.LightEmission = 1
		particles.Size = NumberSequence.new(1)
		particles.Texture = "http://www.roblox.com/asset/?id=189287371"
		particles.Transparency = NumberSequence.new(0)
		particles.ZOffset = 0
		particles.Lifetime = NumberRange.new(1, 2)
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