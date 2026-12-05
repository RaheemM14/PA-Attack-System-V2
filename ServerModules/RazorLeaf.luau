-- SETTINGS
local size = Vector3.new(4,1,4)
local color = BrickColor.new("Bright green") 
local transparency = 0
local material = "SmoothPlastic"
local lifetime = 7





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player, foo, velocity)

	-- Properties setup
	local properties = {
		BrickColor = color,
		Size = size,
		Material = material,
		Transparency = transparency
	}

	local bodyOfLoop = function(i)
		properties["CFrame"] = player.Character.Torso.CFrame * CFrame.new(Vector3.new(0, 0, -7))
		local damage = helperFuncs.CritDamage(5, 20/9)

		templates.SingleProjectile(player, properties, velocity, lifetime, damage, nil, nil, nil, true)
	end
	helperFuncs.LoopAttack(bodyOfLoop, 11)

end

return Use