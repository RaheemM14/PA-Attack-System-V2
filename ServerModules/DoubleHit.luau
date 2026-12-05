-- SETTINGS
local size = Vector3.new(6,6,6) 
local color = BrickColor.new("Khaki")
local transparency = 0.3
--local size2 = Vector3.new(6,6,6) 
--local color2 = BrickColor.new("Khaki")
--local transparency2 = 0.3
local lifetime = 1





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player, foo, velocity)
	

	-- Properties setup
	local properties = {
		Size = size,
		BrickColor = color,
		Transparency = transparency,
	}
	

	local torso = player.Character.Torso
	
	for offset = -4, 4, 8 do -- once will have offset be -4, then second will be 4
		properties["CFrame"] = torso.CFrame * CFrame.new(offset, 0, 15)
		local damage = helperFuncs.CritDamage(35)
		
		templates.SingleProjectile(player, properties, velocity, lifetime, damage)
	end

end

return Use