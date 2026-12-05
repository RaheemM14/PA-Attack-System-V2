-- SETTINGS
local size = Vector3.new(10,10,10) 
local color = BrickColor.new("Pastel violet")
local transparency = 0.3
--local size2 = Vector3.new(10,10,10) 
--local color2 = BrickColor.new("Pastel violet")
--local transparency2 = 0.3
local lifetime = 7





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player, foo, velocity)

	local damage = helperFuncs.CritDamage(60)

	-- Properties setup
	local properties = {
		Size = size,
		BrickColor = color,
		Transparency = transparency,
	}
	local lightProperties = {
		Brightness = 5,
		Color = Color3.new(1, 1, 1),
		Range = 10
	}


	local torso = player.Character.Torso

	for offset = -10, 10, 20 do -- once will have offset be -10, then second will be 10
		properties["CFrame"] = torso.CFrame * CFrame.new(offset, 0, 0)

		templates.SingleProjectile(player, properties, velocity, lifetime, damage, nil, {lightProperties})
	end

end

return Use