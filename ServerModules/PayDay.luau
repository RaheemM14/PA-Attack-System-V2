-- SETTINGS
local size = Vector3.new(2,1,4)
local color = BrickColor.new("New Yeller") 
local transparency = 0
local reflectance = 0.1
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
		Transparency = transparency,
		Reflectance = reflectance
	}

	local bodyOfLoop = function(i)
		properties["CFrame"] = player.Character.Torso.CFrame * CFrame.new(Vector3.new(0, 0, -7))
		local damage = helperFuncs.CritDamage(5)

		templates.SingleProjectile(player, properties, velocity, lifetime, damage, nil, nil, nil, true)
	end
	helperFuncs.LoopAttack(bodyOfLoop, 8, 0.08)

end

return Use