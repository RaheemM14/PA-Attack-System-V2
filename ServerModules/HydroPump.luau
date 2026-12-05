-- SETTINGS

local color = BrickColor.new("Medium blue") 
local transparency = 0.4
local material = "SmoothPlastic"
local lifetime = 7





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player, foo, velocity)

	-- Properties setup
	local properties = {
		BrickColor = color,
		Transparency = transparency,
		Material = material
	}

	local bodyOfLoop = function(i)
		properties["Size"] = Vector3.new(math.random(6,8),math.random(6,8),math.random(6,8))
		properties["CFrame"] = player.Character.Torso.CFrame * CFrame.new(0, 0, -7)
		local damage = helperFuncs.CritDamage(10)

		templates.SingleProjectile(player, properties, velocity, lifetime, damage)
	end
	helperFuncs.LoopAttack(bodyOfLoop, 11)

end

return Use