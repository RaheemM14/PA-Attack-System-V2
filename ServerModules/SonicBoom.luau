-- SETTINGS
local size = Vector3.new(6,2,6) 
local color = BrickColor.new("White") 
local transparency = 0.6
local material = "Neon"
local lifetime = 7





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player, foo, velocity)

	local damage = helperFuncs.CritDamage(20, 4)

	-- Properties setup
	local properties = {
		Size = size,
		BrickColor = color,
		Transparency = transparency,
		Material = material,
		CFrame = player.Character.Torso.CFrame * CFrame.new(0, 0, -7)
	}
	local lightProperties = {
		Brightness = 5,
		Color = Color3.new(1,1,1),
		Range = 5
	}


	local onHit = function(hit)
		local hitPos = hit:IsA("Player") and hit.Character.Torso.Position or hit.Torso.Position

		helperFuncs.Explosion(hitPos)
	end


	templates.SingleProjectile(player, properties, velocity, lifetime, damage, onHit, {lightProperties})

end

return Use