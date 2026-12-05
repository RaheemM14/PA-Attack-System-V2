-- SETTINGS
local color = BrickColor.new("Brown") 
local transparency = 0
local material = "Slate"
local lifetime = 7





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player, foo, velocity)

	local damage = helperFuncs.CritDamage(50)

	-- Properties setup
	local properties = {
		Size = Vector3.new(math.random(7,8),math.random(7,8),math.random(7,8)), -- Originally, rolled at the creation of the server
		BrickColor = color,
		Transparency = transparency,
		Material = material,
		CFrame = player.Character.Torso.CFrame * CFrame.new(0, 0, -7)
	}


	templates.SingleProjectile(player, properties, velocity, lifetime, damage)

end

return Use