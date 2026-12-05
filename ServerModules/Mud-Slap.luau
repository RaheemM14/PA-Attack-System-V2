-- SETTINGS

local color = BrickColor.new("Brown") 
local transparency = 0.2
local material = "SmoothPlastic"
local lifetime = 7





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player, foo, velocity)

	local damage = helperFuncs.CritDamage(20)

	-- Properties setup
	local properties = {
		Size = Vector3.new(math.random(7,8),math.random(7,8),math.random(7,8)) ,
		BrickColor = color,
		Transparency = transparency,
		Material = material,
		CFrame = player.Character.Torso.CFrame * CFrame.new(0, 0, -7)
	}


	templates.SingleProjectile(player, properties, velocity, lifetime, damage)

end

return Use