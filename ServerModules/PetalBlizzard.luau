-- SETTINGS

local transparency = 0.3
local material = "SmoothPlastic"
local lifetime = 7





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player, foo, velocity)

	-- Properties setup
	local properties = {
		Transparency = transparency,
		Material = material
	}

	local bodyOfLoop = function(i)
		properties["BrickColor"] = math.random(1, 2) == 1 and BrickColor.new("Carnation pink") or BrickColor.new("Bright green") 
		properties["Size"] = Vector3.new(math.random(9,11),math.random(9,11),math.random(9,11))
		properties["CFrame"] = player.Character.Torso.CFrame * CFrame.new(math.random(-5,5), math.random(-5,5), -7)
		local damage = helperFuncs.CritDamage(5)

		templates.SingleProjectile(player, properties, velocity, lifetime, damage)
	end
	helperFuncs.LoopAttack(bodyOfLoop, 18)

end

return Use