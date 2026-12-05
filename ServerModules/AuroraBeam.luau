-- SETTINGS
local size = Vector3.new(3,3,3) 
local material = "Neon"
local transparency = 0.3
local lifetime = 7





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player, foo, velocity)

	-- Properties setup
	local properties = {
		Size = size,
		Material = material,
		Transparency = transparency
	}
	local lightProperties = {
		Brightness = 2,
		Color = Color3.new(0, 170/255, 1),
		Range = 10
	}
	
	local bodyOfLoop = function(i)
		properties["BrickColor"] = BrickColor.Random()
		properties["CFrame"] = player.Character.Torso.CFrame * CFrame.new(Vector3.new(0, 0, -7))
		local damage = helperFuncs.CritDamage(10)

		templates.SingleProjectile(player, properties, velocity, lifetime, damage, nil, {lightProperties}, nil, true)
	end
	helperFuncs.LoopAttack(bodyOfLoop, 13)

end

return Use