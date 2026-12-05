-- SETTINGS

local color = BrickColor.new("Dusty Rose") 
local material = "Neon"
local transparency = 0.4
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
	local lightProperties = {
		Brightness = 3,
		Color = Color3.new(212/255, 151/255, 10/255),
		Range = 15
	}

	local bodyOfLoop = function(i)
		properties["Size"] = Vector3.new(math.random(6,8),math.random(6,8),math.random(6,8))
		properties["CFrame"] = player.Character.Torso.CFrame * CFrame.new(0, 0, -7)
		local damage = helperFuncs.CritDamage(5)

		templates.SingleProjectile(player, properties, velocity, lifetime, damage, nil, {lightProperties})
	end
	helperFuncs.LoopAttack(bodyOfLoop, 18)

end

return Use