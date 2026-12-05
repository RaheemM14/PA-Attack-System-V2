-- SETTINGS

local color = BrickColor.new("Pastel blue-green") 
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
		properties["Size"] = Vector3.new(math.random(7,11),math.random(7,11),math.random(7,11))
		properties["CFrame"] = player.Character.Torso.CFrame * CFrame.new(math.random(-3,3), math.random(-3,3), -7)
		local damage = helperFuncs.CritDamage(10)

		templates.SingleProjectile(player, properties, velocity, lifetime, damage)
	end
	helperFuncs.LoopAttack(bodyOfLoop, 11)

end

return Use