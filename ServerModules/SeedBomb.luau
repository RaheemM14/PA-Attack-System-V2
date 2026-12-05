-- SETTINGS
local size = Vector3.new(6,6,6) 
local color = BrickColor.new("Brown")
local transparency = 0
local reflectance = 0
local size2 = Vector3.new(8,8,8) 
local color2 = BrickColor.new("Daisy orange")
local transparency2 = 0.7
local reflectance2 = 0
local material = "SmoothPlastic"
local lifetime = 7





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player, foo, velocity)

	local damage = helperFuncs.CritDamage(80)

	-- Properties setup
	local properties1 = {
		Size = size,
		BrickColor = color,
		Transparency = transparency,
		Reflectance = reflectance,
		Material = material,
		CFrame = player.Character.Torso.CFrame * CFrame.new(0, 0, -7)
	}
	local properties2 = {
		Size = size2,
		BrickColor = color2,
		Transparency = transparency2,
		Reflectance = reflectance2,
		Material = material,
		CFrame = player.Character.Torso.CFrame * CFrame.new(0, 0, -7)
	}
	local lightProperties = { -- why lol
		Brightness = 0,
		Color = Color3.new(85/255, 0, 127/255),
		Range = 0
	}


	local onHit = function(hit)
		local hitPos = hit:IsA("Player") and hit.Character.Torso.Position or hit.Torso.Position

		helperFuncs.Explosion(hitPos)
	end


	templates.SingleProjectile(player, properties1, velocity, lifetime, damage, onHit)
	templates.SingleProjectile(player, properties2, velocity, lifetime, damage, onHit, {lightProperties})

end

return Use