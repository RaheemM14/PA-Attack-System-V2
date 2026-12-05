-- SETTINGS
 
local color = BrickColor.new("Dark blue") 
local material = "Neon"
local transparency = 0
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
		Brightness = 5,
		Color = Color3.new(255/255, 13/255, 255/255),
		Range = 5
	}

	local bodyOfLoop = function(i)
		properties["Size"] = Vector3.new(math.random(6,7),math.random(6,7),math.random(6,7))
		properties["CFrame"] = player.Character.Torso.CFrame * CFrame.new(math.random(-7,7), math.random(-7,7), -7)
		local damage = helperFuncs.CritDamage(10)

		templates.SingleProjectile(player, properties, velocity, lifetime, damage, nil, {lightProperties})
	end
	helperFuncs.LoopAttack(bodyOfLoop, 11)

end

return Use