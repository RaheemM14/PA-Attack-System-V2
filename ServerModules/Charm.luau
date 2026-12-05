local transparency = 0.5
local material = "SmoothPlastic"
local color = BrickColor.new("Pink")
local size = Vector3.new(24, 24, 24)





local helperFuncs = require(script.Parent.Parent.SubOperations.HelperFuncs)
local templates = require(script.Parent.Parent.SubOperations.AttackTemplates)

-- SCRIPT
function Use(player, foo, velocity)

	-- Properties setup
	local properties = {
		Transparency = transparency,
		Material = material,
		BrickColor = color,
		Size = size
	}

	local damage = 0
	local range = 20
	
	templates.AoEAttack(player, properties, range, damage, function(hit)
		if hit:IsA("Player") then
			if hit.Character and hit.Character:FindFirstChild("Humanoid") then
				hit.Character.Humanoid.Sit = true
			end
		end
	end)

end

return Use