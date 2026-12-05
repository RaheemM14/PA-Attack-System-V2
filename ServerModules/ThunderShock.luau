-- SETTINGS

local color = BrickColor.new("New Yeller") 
local material = "Neon"
local transparency = 0.6
local reflectance = 0.3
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
	local lightProperties = {
		Brightness = 13,
		Color = Color3.new(1, 1, 0),
		Range = 13
	}

	local bodyOfLoop = function(i)
		properties["Size"] = Vector3.new(math.random(3,5),math.random(3,5),math.random(3,5))
		properties["CFrame"] = player.Character.Torso.CFrame * CFrame.new(Vector3.new(0, 0, -7))
		local damage = helperFuncs.CritDamage(5)

		templates.SingleProjectile(player, properties, velocity, lifetime, damage, nil, {lightProperties})
	end
	helperFuncs.LoopAttack(bodyOfLoop, 8)

end

return Use