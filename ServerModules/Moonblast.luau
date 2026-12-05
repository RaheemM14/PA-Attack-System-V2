-- SETTINGS
local size = Vector3.new(15,15,15) 
local color = BrickColor.new("Dark stone grey") 
local material = "Neon"
local transparency = 0
local lifetime = 7





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player, foo, velocity)

	local damage = helperFuncs.CritDamage(95)

	-- Properties setup
	local properties = {
		Size = size,
		BrickColor = color,
		Transparency = transparency,
		Material = material,
		CFrame = player.Character.Torso.CFrame * CFrame.new(0, 0, -7)
	}
	local lightProperties = {
		Brightness = 0,
		Color = Color3.new(85/255, 0, 127/255),
		Range = 0
	}
	
	
	local onHit = function(hit)
		local hitPos = hit:IsA("Player") and hit.Character.Torso.Position or hit.Torso.Position
		helperFuncs.Explosion(hitPos)
	end


	templates.SingleProjectile(player, properties, velocity, lifetime, damage, onHit, {lightProperties})

end

return Use