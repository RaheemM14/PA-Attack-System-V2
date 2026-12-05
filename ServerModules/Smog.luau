-- SETTINGS
local color = BrickColor.new("Black") 
local transparency = 0.2
local material = "Plastic"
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
		Brightness = 2,
		Color = Color3.new(26/255, 0, 39/255),
		Range = 2
	}

	local bodyOfLoop = function(i)
		properties["Size"] = Vector3.new(math.random(7,10),math.random(7,10),math.random(7,10))   -- originally rolled at server's creation
		properties["CFrame"] = player.Character.Torso.CFrame * CFrame.new(0, 0, -7)
		local damage = helperFuncs.CritDamage(5)

		templates.SingleProjectile(player, properties, velocity, lifetime, damage)
	end
	helperFuncs.LoopAttack(bodyOfLoop, 6)

end

return Use