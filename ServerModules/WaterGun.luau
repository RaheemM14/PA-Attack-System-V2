-- SETTINGS
local color = BrickColor.new("Bright blue") 
local transparency = 0.7
local material = "SmoothPlastic"
local reflectance = 0
local lifetime = 7





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player, foo, velocity)

	-- Properties setup
	local properties = {
		BrickColor = color,
		Material = material,
		Transparency = transparency,
		Reflectance = reflectance
	}

	local bodyOfLoop = function(i)
		properties["Size"] = Vector3.new(math.random(4,5),math.random(4,5),math.random(4,5)) -- originally rolled outside of the use function
		properties["CFrame"] = player.Character.Torso.CFrame * CFrame.new(Vector3.new(0, 0, -7))
		local damage = helperFuncs.CritDamage(5)

		templates.SingleProjectile(player, properties, velocity, lifetime, damage)
	end
	helperFuncs.LoopAttack(bodyOfLoop, 8)

end

return Use