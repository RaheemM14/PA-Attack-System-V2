-- SETTINGS
local size = Vector3.new(5,5,5) 
local color = BrickColor.new("Pastel light blue") 
local transparency = 0.7
local lifetime = 7





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player, foo, velocity)

	-- Properties setup
	local properties = {
		Size = size,
		BrickColor = color,
		Transparency = transparency
	}

	local bodyOfLoop = function(i)
		properties["CFrame"] = player.Character.Torso.CFrame * CFrame.new(math.random(-3,3), math.random(-3,3), -7)
		local damage = helperFuncs.CritDamage(5)

		templates.SingleProjectile(player, properties, velocity, lifetime, damage)
	end
	helperFuncs.LoopAttack(bodyOfLoop, 13)

end

return Use