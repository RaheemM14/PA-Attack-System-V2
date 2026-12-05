-- SETTINGS
local size = Vector3.new(17, 2, 17) 
local color = BrickColor.new("Reddish brown") 
local material = "Slate"
local transparency = 0
local lifetime = 7





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player, foo, velocity)

	local damage = helperFuncs.CritDamage(90)

	-- Properties setup
	local properties1 = {
		Size = size,
		BrickColor = color,
		Transparency = transparency,
		Material = material,
		CFrame = player.Character.Torso.CFrame*CFrame.new(0, 0, -7) -- vanilla: 0, -1, -7
	}
	
	velocity = Vector3.new(velocity.X, 0, velocity.Z)

	templates.SingleProjectile(player, properties1, velocity, lifetime, damage, nil, nil, nil, true)

end

return Use