-- SETTINGS

local color = BrickColor.new("Deep orange") 
local transparency = 0.5
local lifetime = 7
local material = "Neon"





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
		Color = Color3.new(212/255, 151/255, 10/255),
		Range = 10
	}

	for i = 1, 8 do
		properties["Size"] = Vector3.new(math.random(1,3),math.random(1,4),math.random(2,4))
		properties["CFrame"] = player.Character.Torso.CFrame * CFrame.new(0, 0, -7)
		local damage = helperFuncs.CritDamage(5)

		templates.SingleProjectile(player, properties, velocity, lifetime, damage, nil, {lightProperties})
	end

end

return Use