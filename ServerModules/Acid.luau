-- SETTINGS
local color = BrickColor.new("Plum") 
local transparency = 0.3
local lifetime = 7





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player, foo, velocity)
	
	-- Properties setup
	local properties = {
		BrickColor = color,
		Transparency = transparency
	}
	
	
	local bodyOfLoop = function(i)
		properties["Size"] = Vector3.new(math.random(3,5),math.random(3,5),math.random(3,5))
		properties["CFrame"] = player.Character.Torso.CFrame * CFrame.new(0, 0, -7)
		local damage = helperFuncs.CritDamage(5)

		templates.SingleProjectile(player, properties, velocity, lifetime, damage)
	end
	helperFuncs.LoopAttack(bodyOfLoop, 8)
	
end

return Use